import 'package:flutter/material.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';

/// Blue for words and small icons. The blue of filled buttons is too dark for
/// that on a dark surface.
Color editAccent(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
        ? context.tokens.interactiveBlue
        : context.tokens.primaryBlue;

/// The panel at the bottom of the screen, above the keyboard, where a part of
/// a document is changed.
class EditPanel extends StatelessWidget {
  const EditPanel({
    super.key,
    required this.field,
    required this.tools,
    this.note,
    this.error,
    required this.onCancel,
    required this.onDone,
  });

  final Widget field;

  /// In front of Cancel and Done.
  final Widget tools;
  final String? note;
  final String? error;
  final VoidCallback onCancel;
  final VoidCallback onDone;

  /// True for a phone on its side with the keyboard open. The panel then needs
  /// the room of the top bar, or it would hide what is being changed.
  static bool isTight(BuildContext context) {
    // The Scaffold takes the keyboard out of the MediaQuery of its body.
    final view = MediaQueryData.fromView(View.of(context));
    return view.size.height - view.viewInsets.bottom < 420;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    final message = error ?? note;

    Widget button(String label, FontWeight weight, VoidCallback onPressed) =>
        Flexible(
          child: TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              minimumSize: const Size(48, 48),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              foregroundColor: editAccent(context),
            ),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DocViewTypography.labelLg.copyWith(
                color: editAccent(context),
                fontWeight: weight,
              ),
            ),
          ),
        );

    return Material(
      color: tokens.surface,
      elevation: 12,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        side: BorderSide(color: tokens.hairline),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: tokens.surfaceAlt,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: error == null ? tokens.hairline : tokens.error,
                  ),
                ),
                child: field,
              ),
              if (message != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 6, 4, 0),
                  child: Semantics(
                    liveRegion: error != null,
                    child: Text(
                      message,
                      style: DocViewTypography.bodySm.copyWith(
                        color:
                            error == null ? tokens.textSecondary : tokens.error,
                      ),
                    ),
                  ),
                ),
              Row(
                children: [
                  tools,
                  // The buttons for the text keep their size; long names of
                  // these two get shorter.
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        button(l10n.actionCancel, FontWeight.w500, onCancel),
                        button(l10n.actionDone, FontWeight.w700, onDone),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// For the text field of the panel, which has the frame around it.
  static const InputDecoration fieldDecoration = InputDecoration(
    isCollapsed: true,
    filled: false,
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
  );
}

/// The bottom of the screen while no panel is open: what to do, and [action].
class EditHintBar extends StatelessWidget {
  const EditHintBar({super.key, this.action});

  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: EdgeInsetsDirectional.only(
        start: 16,
        end: 8,
        bottom: MediaQuery.paddingOf(context).bottom,
      ),
      constraints: const BoxConstraints(minHeight: 48),
      decoration: BoxDecoration(
        color: tokens.surface,
        border: Border(top: BorderSide(color: tokens.hairline)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                context.l10n.editHint,
                style: DocViewTypography.bodySm.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ),
          ),
          if (action case final action?) ...[
            const SizedBox(width: 8),
            Flexible(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                heightFactor: 1,
                child: action,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
