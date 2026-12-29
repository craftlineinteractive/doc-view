import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../tools/tool_registry.dart';
import 'edit_flow.dart';

/// The text of a PDF can't be changed, but these tools work on the open file.
Future<void> showPdfEditMenu(
  BuildContext context, {
  required String path,
  bool hasPassword = false,
  required VoidCallback onManagePages,
}) async {
  if (hasPassword) {
    return showEditMessage(context, context.l10n.editUnavailableProtected);
  }
  final tokens = context.tokens;
  final tools = [
    for (final id in const ['add_text', 'sign', 'manage_pages'])
      toolRegistry.firstWhere((tool) => tool.id == id),
  ];
  final chosen = await showModalBottomSheet<ToolDef>(
    context: context,
    backgroundColor: tokens.surface,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    isScrollControlled: true,
    builder: (context) => SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final tool in tools)
              if (tool.isEnabled())
                ListTile(
                  minTileHeight: 56,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                  leading: Icon(tool.icon, color: tokens.primaryBlue),
                  title: Text(
                    tool.title(context.l10n),
                    style: DocViewTypography.titleMd.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                  onTap: () => Navigator.of(context).pop(tool),
                ),
          ],
        ),
      ),
    ),
  );
  if (chosen == null || !context.mounted) return;
  if (chosen.id == 'manage_pages') return onManagePages();
  await context.push(chosen.route!, extra: {'filePath': path});
}
