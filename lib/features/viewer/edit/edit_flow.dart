import 'dart:io';
import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../../core/utils/app_log.dart';
import '../../../data/models/doc_file.dart';
import '../../../data/models/document_edit.dart';
import '../../../data/services/edit/document_editor.dart';
import '../../../shared/widgets/buttons/doc_buttons.dart';
import '../../../shared/widgets/dialogs/doc_dialog.dart';
import '../../../shared/widgets/modals/monthly_limit_sheet.dart';
import '../../providers/providers.dart';
import 'edit_session_controller.dart';

/// Formats whose content can be changed in the app.
bool canEditFormat(String extension) => const {
      'txt', 'md', 'log', 'csv', 'tsv', //
      'xlsx', 'xlsm', 'docx', 'docm', 'pptx', 'pptm',
    }.contains(extension.toLowerCase());

bool _isStarting = false;

/// Opens [file] for editing. Null when that is not possible or the person
/// decided against it; a message has then been shown. Null too for a second
/// tap while the first one is still opening the file.
Future<EditSessionController?> startEditing(
  BuildContext context,
  WidgetRef ref,
  DocFile file,
) async {
  if (_isStarting) return null;
  _isStarting = true;
  try {
    return await _start(context, ref, file);
  } finally {
    _isStarting = false;
  }
}

Future<EditSessionController?> _start(
  BuildContext context,
  WidgetRef ref,
  DocFile file,
) async {
  final drafts = ref.read(editDraftStoreProvider);
  final copies = ref.read(editedCopyServiceProvider);
  if (!await ToolQuotaGuard.checkOrShowLimit(context, ref)) return null;

  final DocumentEditor? editor;
  try {
    editor = await _openEditor(file.path, file.extension);
  } catch (e, st) {
    AppLog.e('Edit', 'open_failed', e, st);
    if (context.mounted) {
      final l10n = context.l10n;
      showEditMessage(
        context,
        switch (e) {
          EditRefused(reason: EditRefusal.tooLarge) =>
            l10n.editUnavailableTooLarge,
          EditRefused(reason: EditRefusal.protected) =>
            l10n.editUnavailableProtected,
          _ => l10n.editUnavailable,
        },
      );
    }
    return null;
  }
  if (editor == null || !context.mounted) return null;

  if (editor.isSigned) {
    final isAccepted = await showDocConfirmDialog(
      context: context,
      title: context.l10n.editAction,
      body: context.l10n.editSignedWarning,
      confirmLabel: context.l10n.actionContinue,
    );
    if (isAccepted != true || !context.mounted) return null;
  }

  final session = EditSessionController(
    file: file,
    editor: editor,
    drafts: drafts,
    copies: copies,
  );
  final draft = await drafts.load(file.path);
  if (draft != null && draft.isNotEmpty) {
    if (!context.mounted) {
      session.dispose();
      return null;
    }
    final isWanted = await showDocConfirmDialog(
      context: context,
      title: context.l10n.editRestoreTitle,
      body: context.l10n.editRestoreBody,
      confirmLabel: context.l10n.actionContinue,
      cancelLabel: context.l10n.pagesDiscardButton,
    );
    switch (isWanted) {
      case true:
        await session.restoreDraft();
      case false:
        await session.discard();
      case null:
        // Closed without an answer: ask again next time.
        session.dispose();
        return null;
    }
  }
  return session;
}

Future<DocumentEditor?> _openEditor(String path, String extension) =>
    Isolate.run(() => editorFor(extension, File(path).readAsBytesSync()));

/// Saves the copy and tells the person. False when that failed; the changes are
/// then still in [session].
Future<bool> saveEditing(
  BuildContext context,
  WidgetRef ref,
  EditSessionController session,
) async {
  final isFirst = session.saved == null;
  try {
    final copy = await session.save();
    if (context.mounted) {
      final l10n = context.l10n;
      showEditMessage(
        context,
        session.switchedToUtf8
            ? '${l10n.editSavedAs(copy.file.name)}\n${l10n.editSwitchedToUtf8}'
            : l10n.editSavedAs(copy.file.name),
      );
      if (isFirst) await ToolQuotaGuard.recordSuccessUse(ref);
    }
    return true;
  } catch (e, st) {
    AppLog.e('Edit', 'save_failed', e, st);
    if (context.mounted) showEditMessage(context, context.l10n.editSaveFailed);
    return false;
  }
}

enum _Leave { save, discard }

/// Ends [session], after asking what to do with unsaved changes. True when it
/// has ended. When there is a saved copy, it is opened in place of the original.
Future<bool> confirmLeaveEditing(
  BuildContext context,
  WidgetRef ref,
  EditSessionController session,
) async {
  if (session.isSaving) return false;
  if (session.hasUnsavedChanges) {
    final answer = await showDialog<_Leave>(
      context: context,
      builder: (_) => const _LeaveDialog(),
    );
    if (!context.mounted) return false;
    switch (answer) {
      case _Leave.save:
        if (!await saveEditing(context, ref, session)) return false;
      case _Leave.discard:
        await session.discard();
      case null:
        return false;
    }
  }
  final saved = session.saved;
  if (saved != null && context.mounted) {
    context.pushReplacement('/viewer', extra: saved.file);
  }
  return true;
}

/// Shows [text] in place of an earlier message.
void showEditMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

/// Tells the screen around the viewer that Back belongs to the editor now.
class EditModeNotification extends Notification {
  const EditModeNotification({required this.isEditing});

  final bool isEditing;
}

/// Around a viewer that can edit. While there is a [session], Back asks about
/// unsaved changes instead of closing the document.
class EditScope extends ConsumerStatefulWidget {
  const EditScope({
    super.key,
    required this.session,
    required this.onEnded,
    this.onBeforeLeave,
    required this.child,
  });

  final EditSessionController? session;

  /// The session has ended: go back to showing the document. The scope closes
  /// the session itself.
  final VoidCallback onEnded;

  /// Hands over what is typed but not in the session yet. False when that is
  /// not possible: the person then stays, and sees why.
  final Future<bool> Function()? onBeforeLeave;
  final Widget child;

  @override
  ConsumerState<EditScope> createState() => _EditScopeState();
}

class _EditScopeState extends ConsumerState<EditScope> {
  bool _isLeaving = false;

  @override
  void didUpdateWidget(EditScope oldWidget) {
    super.didUpdateWidget(oldWidget);
    final session = widget.session;
    final old = oldWidget.session;
    if (session == old) return;
    EditModeNotification(isEditing: session != null).dispatch(context);
    // The widgets below still listen to it in this frame.
    if (old != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
    }
  }

  @override
  void dispose() {
    widget.session?.dispose();
    super.dispose();
  }

  Future<void> _leave(EditSessionController session) async {
    if (_isLeaving) return;
    _isLeaving = true;
    try {
      if (await widget.onBeforeLeave?.call() == false || !mounted) return;
      final hasEnded = await confirmLeaveEditing(context, ref, session);
      if (hasEnded && mounted) widget.onEnded();
    } finally {
      _isLeaving = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = widget.session;
    return PopScope(
      canPop: session == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && session != null) _leave(session);
      },
      child: widget.child,
    );
  }
}

class _LeaveDialog extends StatelessWidget {
  const _LeaveDialog();

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    final navigator = Navigator.of(context);

    Widget plain(String label, Color color, VoidCallback onPressed) =>
        TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: DocViewTypography.labelLg.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        );

    return Dialog(
      backgroundColor: tokens.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: tokens.hairline),
      ),
      insetPadding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.editLeaveTitle,
              textAlign: TextAlign.center,
              style: DocViewTypography.headlineSm.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 19,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.editLeaveBody,
              textAlign: TextAlign.center,
              style: DocViewTypography.bodyMedium.copyWith(
                color: tokens.textSecondary,
                fontSize: 14,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: DocPrimaryButton(
                label: l10n.pagesActionSave,
                onPressed: () => navigator.pop(_Leave.save),
              ),
            ),
            const SizedBox(height: 4),
            plain(
              l10n.pagesDiscardButton,
              tokens.error,
              () => navigator.pop(_Leave.discard),
            ),
            plain(
              l10n.annotateDiscardDialogActionKeep,
              tokens.textPrimary,
              navigator.pop,
            ),
          ],
        ),
      ),
    );
  }
}
