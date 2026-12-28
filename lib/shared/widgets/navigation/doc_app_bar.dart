import 'package:flutter/material.dart';
import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/doc_view_colors.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../buttons/doc_icon_button.dart';

/// Top App Bar for the Home screen.
/// Large "Doc View" title with rescan and multi-select actions.
class DocHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onSelectTap;
  final VoidCallback? onScanTap;

  const DocHomeAppBar({
    super.key,
    required this.onSelectTap,
    this.onScanTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: 20,
      title: Text(
        'Doc View',
        style: DocViewTypography.largeTitle.copyWith(
          color: tokens.textPrimary,
        ),
      ),
      actions: [
        if (onScanTap != null)
          DocIconButton(
            icon: AppIcons.refresh,
            tooltip: context.l10n.tooltipRescan,
            onPressed: onScanTap,
          ),
        DocIconButton(
          icon: AppIcons.selectAll,
          tooltip: context.l10n.tooltipSelectFiles,
          onPressed: onSelectTap,
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}

/// Looks like a search field and opens the search screen when tapped.
class HomeSearchBar extends StatelessWidget {
  final VoidCallback onTap;

  const HomeSearchBar({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Tooltip(
      message: context.l10n.tooltipSearch,
      child: Material(
        color: isDark ? tokens.surface : tokens.hairline,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(AppIcons.search, size: 21, color: tokens.textSecondary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      context.l10n.searchHint,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: DocViewTypography.bodyLg.copyWith(
                        color: tokens.textSecondary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Standard Sub-screen App Bar with back navigation, centered or start title, and actions.
class DocSubAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;
  final List<Widget>? actions;
  final Widget? leading;
  final PreferredSizeWidget? bottom;

  const DocSubAppBar({
    super.key,
    required this.title,
    this.onBack,
    this.actions,
    this.leading,
    this.bottom,
  });

  @override
  Size get preferredSize => Size.fromHeight(56 + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: leading ??
          (Navigator.canPop(context) || onBack != null
              ? DocIconButton(
                  icon: AppIcons.back,
                  tooltip: context.l10n.tooltipBack,
                  onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                )
              : null),
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: DocViewTypography.headlineSm.copyWith(
          color: tokens.textPrimary,
        ),
      ),
      actions: actions,
      bottom: bottom,
    );
  }
}

/// App Bar displayed when multi-selection mode is active.
class DocSelectionAppBar extends StatelessWidget implements PreferredSizeWidget {
  final int selectedCount;
  final int totalCount;
  final VoidCallback onSelectAll;
  final VoidCallback onCancel;
  final VoidCallback? onDelete;

  const DocSelectionAppBar({
    super.key,
    required this.selectedCount,
    required this.totalCount,
    required this.onSelectAll,
    required this.onCancel,
    this.onDelete,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final allSelected = selectedCount > 0 && selectedCount == totalCount;

    return AppBar(
      backgroundColor: tokens.surfaceAlt,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: DocIconButton(
        icon: AppIcons.close,
        tooltip: context.l10n.tooltipCancelSelection,
        onPressed: onCancel,
      ),
      title: Text(
        context.l10n.selectionCount(selectedCount),
        style: DocViewTypography.headlineSm.copyWith(
          color: tokens.textPrimary,
        ),
      ),
      actions: [
        TextButton(
          onPressed: onSelectAll,
          child: Text(
            allSelected ? context.l10n.actionDeselectAll : context.l10n.actionSelectAll,
            style: DocViewTypography.labelMd.copyWith(
              color: tokens.primaryBlue,
            ),
          ),
        ),
        if (onDelete != null && selectedCount > 0)
          DocIconButton(
            icon: AppIcons.delete,
            tooltip: context.l10n.tooltipDeleteSelected,
            color: DocViewColors.error,
            onPressed: onDelete,
          ),
        const SizedBox(width: 8),
      ],
    );
  }
}

/// Search App Bar featuring pill-style search input with back navigation.
class DocSearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final VoidCallback? onBack;
  final String? hintText;
  final bool autofocus;

  const DocSearchAppBar({
    super.key,
    required this.controller,
    this.onChanged,
    this.onClear,
    this.onBack,
    this.hintText,
    this.autofocus = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final effectiveHint = hintText ?? context.l10n.searchHint;

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: DocIconButton(
        icon: AppIcons.back,
        tooltip: context.l10n.tooltipBack,
        onPressed: onBack ?? () => Navigator.of(context).maybePop(),
      ),
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsetsDirectional.only(end: 16),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: controller,
            autofocus: autofocus,
            onChanged: onChanged,
            style: DocViewTypography.bodyLg.copyWith(color: tokens.textPrimary),
            decoration: InputDecoration(
              hintText: effectiveHint,
              hintStyle: DocViewTypography.bodyMd.copyWith(color: tokens.textSecondary),
              prefixIcon: Icon(AppIcons.search, size: 20, color: tokens.textSecondary),
              suffixIcon: controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(AppIcons.close, size: 18),
                      tooltip: context.l10n.tooltipClearSearch,
                      onPressed: () {
                        controller.clear();
                        onClear?.call();
                      },
                    )
                  : null,
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            ),
          ),
        ),
      ),
    );
  }
}
