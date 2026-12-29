import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/doc_view_colors.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import 'edit_flow.dart';
import 'edit_session_controller.dart';

/// The top bar of a viewer while editing: back, the name, undo, redo and Save.
class EditTopBar extends ConsumerWidget {
  const EditTopBar({
    super.key,
    required this.session,
    this.hasInput = false,
    this.onBeforeAction,
  });

  final EditSessionController session;

  /// Something is typed that the session does not have yet.
  final bool hasInput;

  /// Hands over what is typed but not in the session yet, before undo, redo and
  /// Save. False when that is not possible: the action is then left out.
  final Future<bool> Function()? onBeforeAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Future<void> run(Future<void> Function() action) async {
      if (await onBeforeAction?.call() == false) return;
      await action();
    }

    Widget button(
      IconData icon,
      String tooltip,
      Future<void> Function()? action,
    ) =>
        IconButton(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          icon: Icon(icon, size: 22),
          color: tokens.textPrimary,
          disabledColor: tokens.textSecondary.withValues(alpha: 0.4),
          tooltip: tooltip,
          onPressed: action == null ? null : () => run(action),
        );

    return Container(
      padding: EdgeInsets.fromLTRB(
        8,
        MediaQuery.paddingOf(context).top + 4,
        8,
        8,
      ),
      decoration: BoxDecoration(
        color: (isDark ? DocViewColors.backgroundDark : Colors.white)
            .withValues(alpha: 0.96),
        border: Border(
          bottom: BorderSide(
            color: tokens.hairline.withValues(alpha: 0.6),
            width: 0.5,
          ),
        ),
      ),
      child: ListenableBuilder(
        listenable: session,
        builder: (context, _) => Row(
          children: [
            IconButton(
              icon: Icon(AppIcons.back, color: tokens.textPrimary),
              tooltip: l10n.tooltipBack,
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                session.file.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: DocViewTypography.titleMd.copyWith(
                  color: tokens.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
            button(
              Icons.undo_rounded,
              l10n.pagesActionUndo,
              (session.canUndo || hasInput) && !session.isSaving
                  ? session.undo
                  : null,
            ),
            button(
              Icons.redo_rounded,
              l10n.annotateTooltipRedo,
              session.canRedo && !session.isSaving ? session.redo : null,
            ),
            const SizedBox(width: 4),
            _SaveButton(
              label: l10n.pagesActionSave,
              isSaving: session.isSaving,
              onPressed: (session.hasUnsavedChanges || hasInput) &&
                      !session.isSaving
                  ? () => run(() => saveEditing(context, ref, session))
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  const _SaveButton({
    required this.label,
    required this.isSaving,
    required this.onPressed,
  });

  final String label;
  final bool isSaving;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.32,
      ),
      child: FilledButton(
        key: const Key('edit_save_button'),
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: tokens.primaryBlue,
          foregroundColor: Colors.white,
          disabledBackgroundColor: tokens.surfaceAlt,
          disabledForegroundColor: tokens.textSecondary,
          minimumSize: const Size(64, 36),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: isSaving
            ? SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: tokens.primaryBlue,
                ),
              )
            : Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textScaler: MediaQuery.textScalerOf(context)
                    .clamp(maxScaleFactor: 1.3),
                style: DocViewTypography.labelLg.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
      ),
    );
  }
}
