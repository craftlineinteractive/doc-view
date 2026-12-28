import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../core/constants/file_types.dart';
import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';

/// Segmented control for switching between "Recent" and "Bookmarks",
/// with the item count next to each label.
class DocSegmentedTabs extends StatelessWidget {
  final int selectedIndex;
  final int recentCount;
  final int bookmarksCount;
  final ValueChanged<int> onTabSelected;

  const DocSegmentedTabs({
    super.key,
    required this.selectedIndex,
    required this.recentCount,
    required this.bookmarksCount,
    required this.onTabSelected,
  });

  /// Space above and below the visible control. It belongs to the tap area.
  static const double _outerSpace = 6;

  /// Height with the tap area: 48, of which 36 are visible. It grows with the
  /// text size.
  static double heightOf(BuildContext context) =>
      2 * (_outerSpace + 2) +
      math.max(32, MediaQuery.textScalerOf(context).scale(14) * 1.5 + 4);

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      height: heightOf(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Stack(
          children: [
            Positioned.fill(
              top: _outerSpace,
              bottom: _outerSpace,
              child: DecoratedBox(
                key: const Key('segmented_control'),
                decoration: BoxDecoration(
                  color: isDark ? tokens.surface : tokens.hairline,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            Row(
              children: [
                _Segment(
                  label: context.l10n.tabRecent,
                  count: recentCount,
                  isSelected: selectedIndex == 0,
                  onTap: () => onTabSelected(0),
                ),
                _Segment(
                  label: context.l10n.tabBookmarks,
                  count: bookmarksCount,
                  isSelected: selectedIndex == 1,
                  onTap: () => onTabSelected(1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const _Segment({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: Semantics(
        button: true,
        selected: isSelected,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            margin: const EdgeInsets.symmetric(
              horizontal: 2,
              vertical: DocSegmentedTabs._outerSpace + 2,
            ),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? (isDark ? const Color(0xFF636366) : tokens.surface)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: DocViewTypography.labelLg.copyWith(
                      fontSize: 14,
                      color: tokens.textPrimary,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '$count',
                  style: DocViewTypography.bodyMd.copyWith(
                    color: isSelected && isDark
                        ? tokens.textPrimary
                        : tokens.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Horizontally scrollable row of rounded filter chips:
/// All, PDF, Word, Excel, PPT, TXT, Image.
class DocFilterChipRow extends StatelessWidget {
  final FileCategory? selectedCategory;
  final Map<FileCategory, int>? counts;
  final ValueChanged<FileCategory?> onSelected;

  const DocFilterChipRow({
    super.key,
    required this.selectedCategory,
    this.counts,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final categories = [
      null, // All
      FileCategory.pdf,
      FileCategory.word,
      FileCategory.excel,
      FileCategory.ppt,
      FileCategory.txt,
      FileCategory.image,
    ];

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;
          final label = category == null
              ? context.l10n.filterCategoryAll
              : category.label;
          final count = category != null && counts != null
              ? counts![category]
              : null;

          Color? dotColor;
          if (category != null) {
            dotColor = tokens.categoryColors(category).solid;
          }

          return GestureDetector(
            onTap: () => onSelected(category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? tokens.primaryBlue : tokens.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (dotColor != null) ...[
                    Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsetsDirectional.only(end: 6),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                  Text(
                    count != null ? '$label ($count)' : label,
                    style: DocViewTypography.labelMd.copyWith(
                      color: isSelected ? Colors.white : tokens.textPrimary,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Horizontally scrollable breadcrumb bar for folder navigation.
class DocBreadcrumbBar extends StatelessWidget {
  final List<String> pathSegments;
  final ValueChanged<int> onSegmentTap;

  const DocBreadcrumbBar({
    super.key,
    required this.pathSegments,
    required this.onSegmentTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: tokens.surfaceAlt,
        border: Border(bottom: BorderSide(color: tokens.hairline, width: 1)),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: pathSegments.length,
        separatorBuilder: (_, _) =>
            Icon(AppIcons.chevronRight, size: 16, color: tokens.textSecondary),
        itemBuilder: (context, index) {
          final isLast = index == pathSegments.length - 1;
          final segment = pathSegments[index];

          return Center(
            child: GestureDetector(
              onTap: isLast ? null : () => onSegmentTap(index),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                child: Text(
                  segment,
                  style: DocViewTypography.labelMd.copyWith(
                    color: isLast ? tokens.textPrimary : tokens.interactiveBlue,
                    fontWeight: isLast ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
