import 'package:flutter/material.dart';

import '../../../../core/constants/file_types.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/theme/doc_view_tokens.dart';
import '../../../../core/theme/doc_view_typography.dart';
import '../../../../core/utils/format_utils.dart';
import '../../../../data/models/doc_file.dart';
import '../../../../shared/widgets/buttons/doc_buttons.dart';
import '../../../../shared/widgets/navigation/doc_app_bar.dart';
import '../../../../shared/widgets/navigation/doc_scaffold.dart';
import '../../../../shared/widgets/tiles/file_type_badge.dart';

/// Shared page shell for offline document conversion tools.
class ConvertScaffoldShell extends StatelessWidget {
  const ConvertScaffoldShell({
    required this.title,
    required this.actionLabel,
    required this.onConvert,
    required this.children,
    this.canConvert = true,
    super.key,
  });

  final String title;
  final String actionLabel;
  final VoidCallback? onConvert;
  final List<Widget> children;
  final bool canConvert;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return DocScaffold(
      showDockedBanner: false,
      isAdLoaded: false,
      appBar: DocSubAppBar(title: title),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(
              16,
              12,
              16,
              MediaQuery.paddingOf(context).bottom + 16,
            ),
            decoration: BoxDecoration(
              color: tokens.surface,
              border: Border(top: BorderSide(color: tokens.hairline)),
            ),
            child: DocPrimaryButton(
              key: const Key('convert_action_button'),
              label: actionLabel,
              onPressed: canConvert ? onConvert : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// Card allowing the user to pick or replace the source document for conversion.
class ConvertSourceFileCard extends StatelessWidget {
  const ConvertSourceFileCard({
    required this.file,
    required this.emptyLabel,
    required this.category,
    required this.onPick,
    super.key,
  });

  final DocFile? file;
  final String emptyLabel;
  final FileCategory category;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Material(
      color: tokens.surfaceAlt,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        key: const Key('convert_pick_file_card'),
        onTap: onPick,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: tokens.hairline),
          ),
          child: Row(
            children: [
              FileTypeBadge(
                category: file?.category ?? category,
                size: BadgeSize.large,
                // The only tool for tables reads CSV files.
                extension: file?.extension ??
                    (category == FileCategory.excel ? 'csv' : null),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: file == null
                    ? Text(
                        emptyLabel,
                        style: DocViewTypography.titleMd.copyWith(
                          color: tokens.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            file!.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: DocViewTypography.titleMd.copyWith(
                              color: tokens.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            FormatUtils.formatFileSize(file!.sizeBytes, context.l10n.localeName),
                            style: DocViewTypography.bodySm.copyWith(
                              color: tokens.textSecondary,
                            ),
                          ),
                        ],
                      ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.folder_open_outlined,
                color: tokens.primaryBlue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Output filename input with a fixed extension suffix badge.
class ConvertFileNameField extends StatelessWidget {
  const ConvertFileNameField({
    required this.controller,
    required this.suffixExt,
    super.key,
  });

  final TextEditingController controller;
  final String suffixExt;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return TextField(
      key: const Key('convert_filename_field'),
      controller: controller,
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        labelText: context.l10n.toolsLabelFileName,
        suffixText: suffixExt,
        filled: true,
        fillColor: tokens.surfaceAlt,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: tokens.hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: tokens.hairline),
        ),
      ),
    );
  }
}

/// Compact segmented option chip group for conversion settings.
class ConvertOptionChipGroup<T> extends StatelessWidget {
  const ConvertOptionChipGroup({
    required this.label,
    required this.options,
    required this.selected,
    required this.labelBuilder,
    required this.onSelected,
    super.key,
  });

  final String label;
  final List<T> options;
  final T selected;
  final String Function(T value) labelBuilder;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: DocViewTypography.labelMd.copyWith(
            color: tokens.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((opt) {
            final isSelected = opt == selected;
            return ChoiceChip(
              label: Text(labelBuilder(opt)),
              selected: isSelected,
              onSelected: (_) => onSelected(opt),
              selectedColor: tokens.primaryBlue.withValues(alpha: 0.14),
              labelStyle: DocViewTypography.labelMd.copyWith(
                color: isSelected ? tokens.primaryBlue : tokens.textPrimary,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
              side: BorderSide(
                color: isSelected ? tokens.primaryBlue : tokens.hairline,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
