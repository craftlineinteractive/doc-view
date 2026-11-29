import 'package:flutter/material.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';

/// Specifies which tool help content to display in [ToolHelpSheet].
enum ToolHelpType {
  annotate,
  addText,
  sign,
}

/// Modal bottom sheet presenting illustrated, step-by-step guidance for editor tools.
class ToolHelpSheet extends StatelessWidget {
  const ToolHelpSheet({
    required this.type,
    super.key,
  });

  final ToolHelpType type;

  /// Shows the [ToolHelpSheet] for the given [type].
  static Future<void> show(
    BuildContext context, {
    required ToolHelpType type,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.tokens.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ToolHelpSheet(type: type),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;

    final String sheetTitle;
    final List<_HelpItem> items;

    switch (type) {
      case ToolHelpType.annotate:
        sheetTitle = l10n.toolHelpAnnotateTitle;
        items = [
          _HelpItem(
            icon: Icons.format_underlined,
            iconColor: tokens.primaryBlue,
            title: l10n.toolHelpAnnotateMarkupTitle,
            description: l10n.toolHelpAnnotateMarkupDesc,
          ),
          _HelpItem(
            icon: Icons.edit_outlined,
            iconColor: Colors.deepPurple,
            title: l10n.toolHelpAnnotatePenTitle,
            description: l10n.toolHelpAnnotatePenDesc,
          ),
          _HelpItem(
            icon: Icons.palette_outlined,
            iconColor: Colors.teal,
            title: l10n.toolHelpAnnotateColorsTitle,
            description: l10n.toolHelpAnnotateColorsDesc,
          ),
        ];
        break;

      case ToolHelpType.addText:
        sheetTitle = l10n.toolHelpAddTextTitle;
        items = [
          _HelpItem(
            icon: Icons.text_fields_outlined,
            iconColor: tokens.primaryBlue,
            title: l10n.toolHelpAddTextPlaceTitle,
            description: l10n.toolHelpAddTextPlaceDesc,
          ),
          _HelpItem(
            icon: Icons.rotate_right,
            iconColor: Colors.amber.shade800,
            title: l10n.toolHelpAddTextMoveRotateTitle,
            description: l10n.toolHelpAddTextMoveRotateDesc,
          ),
          _HelpItem(
            icon: Icons.tune_outlined,
            iconColor: Colors.deepOrange,
            title: l10n.toolHelpAddTextStyleTitle,
            description: l10n.toolHelpAddTextStyleDesc,
          ),
        ];
        break;

      case ToolHelpType.sign:
        sheetTitle = l10n.toolHelpSignTitle;
        items = [
          _HelpItem(
            icon: Icons.draw_outlined,
            iconColor: tokens.primaryBlue,
            title: l10n.toolHelpSignCreateTitle,
            description: l10n.toolHelpSignCreateDesc,
          ),
          _HelpItem(
            icon: Icons.open_with,
            iconColor: Colors.teal,
            title: l10n.toolHelpSignMoveRotateTitle,
            description: l10n.toolHelpSignMoveRotateDesc,
          ),
          _HelpItem(
            icon: Icons.content_copy_outlined,
            iconColor: Colors.indigo,
            title: l10n.toolHelpSignSaveTitle,
            description: l10n.toolHelpSignSaveDesc,
          ),
        ];
        break;
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Drag indicator handle
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: tokens.hairline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Header title
            Row(
              children: [
                Icon(
                  Icons.help_outline,
                  color: tokens.primaryBlue,
                  size: 24,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    sheetTitle,
                    style: DocViewTypography.headlineSm.copyWith(
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: l10n.actionClose,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Help items list
            for (final item in items) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: item.iconColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(item.icon, size: 20, color: item.iconColor),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: DocViewTypography.titleMd.copyWith(
                            color: tokens.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.description,
                          style: DocViewTypography.bodySm.copyWith(
                            color: tokens.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],

            const SizedBox(height: 8),

            // Got it button
            FilledButton(
              key: const Key('tool_help_got_it'),
              onPressed: () => Navigator.of(context).pop(),
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(l10n.toolHelpGotIt),
            ),
          ],
        ),
      ),
    );
  }
}

class _HelpItem {
  const _HelpItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String description;
}
