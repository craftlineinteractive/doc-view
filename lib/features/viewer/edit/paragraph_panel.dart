import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import 'edit_panel.dart';
import 'styled_text_controller.dart';

/// Changes the text of one paragraph of a Word or PowerPoint file.
class ParagraphPanel extends StatelessWidget {
  const ParagraphPanel({
    super.key,
    required this.controller,
    required this.onCancel,
    required this.onDone,
  });

  final StyledTextController controller;
  final VoidCallback onCancel;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final look = controller.look;

        Widget button(
          IconData icon,
          String tooltip,
          bool isOn,
          VoidCallback onPressed,
        ) =>
            IconButton(
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              icon: Icon(icon, size: 22),
              isSelected: isOn,
              color: isOn ? editAccent(context) : tokens.textPrimary,
              style: IconButton.styleFrom(
                backgroundColor: isOn ? tokens.blueTint : null,
              ),
              tooltip: tooltip,
              onPressed: onPressed,
            );

        return EditPanel(
          onCancel: onCancel,
          onDone: onDone,
          tools: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              button(
                Icons.format_bold_rounded,
                l10n.addTextBold,
                look.bold,
                () => controller.toggle(bold: true),
              ),
              button(
                Icons.format_italic_rounded,
                l10n.addTextItalic,
                look.italic,
                () => controller.toggle(italic: true),
              ),
              button(
                Icons.format_underlined_rounded,
                l10n.annotateToolbarUnderline,
                look.underline,
                () => controller.toggle(underline: true),
              ),
            ],
          ),
          field: TextField(
            controller: controller,
            autofocus: true,
            minLines: 1,
            maxLines: EditPanel.isTight(context) ? 1 : 5,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            textDirection: _directionOf(controller.text),
            cursorColor: tokens.primaryBlue,
            style: DocViewTypography.bodyLg.copyWith(color: tokens.textPrimary),
            decoration: EditPanel.fieldDecoration,
          ),
        );
      },
    );
  }

  /// The one of the text; without letters that of the app.
  static TextDirection? _directionOf(String text) {
    if (intl.Bidi.startsWithRtl(text)) return TextDirection.rtl;
    if (intl.Bidi.startsWithLtr(text)) return TextDirection.ltr;
    return null;
  }
}
