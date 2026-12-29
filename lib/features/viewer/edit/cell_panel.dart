import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import 'edit_panel.dart';

/// Changes the value or the formula of one cell.
class CellPanel extends StatelessWidget {
  const CellPanel({
    super.key,
    required this.name,
    required this.controller,
    this.note,
    this.error,
    required this.onChanged,
    required this.onCancel,
    required this.onDone,
  });

  /// Such as "B3".
  final String name;
  final TextEditingController controller;
  final String? note;
  final String? error;
  final ValueChanged<String> onChanged;
  final VoidCallback onCancel;
  final VoidCallback onDone;

  /// Excel takes no more in one cell.
  static const int _maxLength = 32767;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return EditPanel(
      note: note,
      error: error,
      onCancel: onCancel,
      onDone: onDone,
      tools: Padding(
        padding: const EdgeInsetsDirectional.only(start: 4),
        child: Text(
          name,
          maxLines: 1,
          textDirection: TextDirection.ltr,
          style: DocViewTypography.labelLg.copyWith(
            color: tokens.textSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      field: TextField(
        controller: controller,
        autofocus: true,
        minLines: 1,
        maxLines: EditPanel.isTight(context) ? 1 : 5,
        // Enter is Done, as in other spreadsheets.
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        inputFormatters: [LengthLimitingTextInputFormatter(_maxLength)],
        onChanged: onChanged,
        onSubmitted: (_) => onDone(),
        // Keeps the keyboard when a formula has a mistake.
        onEditingComplete: () {},
        cursorColor: tokens.primaryBlue,
        style: DocViewTypography.bodyLg.copyWith(color: tokens.textPrimary),
        decoration: EditPanel.fieldDecoration,
      ),
    );
  }
}
