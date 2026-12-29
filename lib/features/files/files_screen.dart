import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/feature_flags.dart';
import '../../core/constants/file_types.dart';
import '../../core/errors/app_errors.dart';
import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/doc_view_colors.dart';
import '../../core/theme/doc_view_tokens.dart';
import '../../core/theme/doc_view_typography.dart';
import '../../core/utils/format_utils.dart';
import '../../data/models/doc_file.dart';
import '../../shared/widgets/ads/ad_placeholders.dart';
import '../../shared/widgets/buttons/doc_icon_button.dart';
import '../../shared/widgets/navigation/doc_app_bar.dart';
import '../../shared/widgets/navigation/doc_scaffold.dart';
import '../../shared/widgets/skeletons/skeleton_variants.dart';
import '../../shared/widgets/status/doc_status_widgets.dart';
import '../../shared/widgets/tiles/file_and_folder_rows.dart';
import '../providers/providers.dart';
import '../tools/widgets/tool_progress_dialog.dart';
import 'controllers/selection_controller.dart';
import 'open_document.dart';
import 'widgets/file_options_sheet.dart';
import 'widgets/sort_bottom_sheet.dart';

/// Screen listing files belonging to a specific [FileCategory] (or all files if null).
/// For document categories (PDF, Word, Excel, PPT, TXT): renders list with SubAppBar,
/// sorting, selection, FileRow items, and native ads after 4th and every 8th item.
/// For the Image category: renders 3-column photo grid with 4pt gaps and check badge selection.
class FilesScreen extends ConsumerWidget {
  const FilesScreen({
    this.category,
    super.key,
  });

  final FileCategory? category;

  /// Loaded ads stay in memory while the list is open, so a long list gets only a few.
  static const int maxAdsInList = 3;

  /// Helper to calculate if a combined list index is an in-feed native ad slot.
  /// First ad appears after 4 files (combined index 4), then every 8 files (13, 22).
  static bool _isAdIndex(int index) {
    return index >= 4 && (index - 4) % 9 == 0 && (index - 4) ~/ 9 < maxAdsInList;
  }

  /// Calculates the original file index given a combined list index containing ads.
  static int _fileIndex(int index) {
    if (index < 4) return index;
    return index - min(maxAdsInList, (index - 4 + 9) ~/ 9);
  }

  /// Calculates the total item count including all inserted in-feed ads.
  static int _totalItemCount(int fileCount) {
    if (fileCount < 4) return fileCount;
    return fileCount + min(maxAdsInList, 1 + (fileCount - 4) ~/ 8);
  }

  void _showBatchDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    List<DocFile> selectedFiles,
  ) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        if (recycleBinEnabled) {
          return AlertDialog(
            title: Text(context.l10n.trashDialogMoveTitle),
            content: Text(
              context.l10n.trashDialogMoveBody(selectedFiles.length),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(context.l10n.actionCancel),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: DocViewColors.error,
                  foregroundColor: Colors.white,
                ),
                onPressed: () async {
                  Navigator.of(dialogContext).pop();
                  final messenger = ScaffoldMessenger.of(context);
                  final l10n = context.l10n;
                  final actionsController =
                      ref.read(fileActionsControllerProvider);

                  final showProgress = selectedFiles.length > 5;
                  if (showProgress && context.mounted) {
                    ToolProgressDialog.show(
                      context,
                      title: l10n.trashActionMove,
                      message: l10n.trashDialogMoveProgress,
                    );
                  }

                  final result =
                      await actionsController.moveToTrash(selectedFiles);

                  if (showProgress && context.mounted) {
                    Navigator.of(context, rootNavigator: true).pop();
                  }

                  ref.read(selectionProvider.notifier).clear();

                  if (!context.mounted) return;
                  if (result.hasSuccesses) {
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(
                          l10n.trashMovedSuccess(result.successfulItems.length),
                        ),
                        duration: const Duration(seconds: 6),
                        persist: false,
                        action: SnackBarAction(
                          label: l10n.trashActionUndo,
                          onPressed: () async {
                            await actionsController
                                .restoreFromTrash(result.successfulItems);
                          },
                        ),
                      ),
                    );
                  } else {
                    if (result.firstErrorReason == TrashErrorReason.notEnoughSpace) {
                      showDialog<void>(
                        context: context,
                        builder: (spaceCtx) => AlertDialog(
                          title: Text(l10n.trashDialogNotEnoughSpaceTitle),
                          content: Text(l10n.trashDialogNotEnoughSpaceBody),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(spaceCtx).pop(),
                              child: Text(l10n.actionCancel),
                            ),
                            FilledButton(
                              onPressed: () {
                                Navigator.of(spaceCtx).pop();
                                context.push('/tools/recycle-bin');
                              },
                              child: Text(l10n.trashActionFreeUpSpace),
                            ),
                          ],
                        ),
                      );
                    } else {
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(
                            result.firstErrorDetails ?? l10n.filesDeleteFailed,
                          ),
                          backgroundColor: DocViewColors.error,
                        ),
                      );
                    }
                  }
                },
                child: Text(context.l10n.trashActionMove),
              ),
            ],
          );
        }

        return AlertDialog(
          title: Text(context.l10n.dialogDeleteTitle),
          content: Text(
            context.l10n.dialogDeleteBody(selectedFiles.length),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(context.l10n.actionCancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: DocViewColors.error,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                final messenger = ScaffoldMessenger.of(context);
                final l10n = context.l10n;
                final result = await ref
                    .read(fileActionsControllerProvider)
                    .deleteFiles(selectedFiles);

                ref.read(selectionProvider.notifier).clear();

                if (!context.mounted) return;
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      result.hasDeletions
                          ? l10n.filesDeletedSuccess(result.deletedCount)
                          : (result.errorMessage ?? l10n.filesDeleteFailed),
                    ),
                  ),
                );
              },
              child: Text(context.l10n.actionDelete),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filesAsync = ref.watch(filesProvider(category));
    final selection = ref.watch(selectionProvider);
    final selectionNotifier = ref.read(selectionProvider.notifier);

    final categoryLabel =
        category != null ? category!.label : context.l10n.categoryAllFiles;
    final isImageCategory = category == FileCategory.image;

    return PopScope(
      canPop: !selection.isSelectionMode,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        selectionNotifier.clear();
      },
      child: DocScaffold(
        showDockedBanner: !selection.isSelectionMode,
        appBar: selection.isSelectionMode
            ? DocSelectionAppBar(
                selectedCount: selection.count,
                totalCount: (filesAsync.value ?? []).length,
                onCancel: selectionNotifier.clear,
                onSelectAll: () {
                  final currentFiles = filesAsync.value ?? [];
                  if (selection.count == currentFiles.length) {
                    selectionNotifier.clear();
                  } else {
                    selectionNotifier.selectAll(
                      currentFiles.map((f) => f.path).toList(),
                    );
                  }
                },
                onDelete: selection.count == 0
                    ? null
                    : () {
                        final currentFiles = filesAsync.value ?? [];
                        final selected = currentFiles
                            .where((f) => selection.isSelected(f.path))
                            .toList();
                        _showBatchDeleteDialog(context, ref, selected);
                      },
              )
            : PreferredSize(
                preferredSize: const Size.fromHeight(56),
                child: filesAsync.maybeWhen(
                  data: (files) => _CategorySubAppBar(
                    title: categoryLabel,
                    subtitle: context.l10n.fileCountPlural(files.length),
                    onBack: () => Navigator.of(context).maybePop(),
                    onSearch: () {
                      if (category != null) {
                        ref
                            .read(searchCategoryProvider.notifier)
                            .setCategory(category);
                      }
                      context.push('/search');
                    },
                    onSort: () => SortBottomSheet.show(context),
                    onSelect: () {
                      // No file is picked: the first one may be scrolled out of sight.
                      if (files.isNotEmpty) selectionNotifier.startSelection();
                    },
                  ),
                  orElse: () => _CategorySubAppBar(
                    title: categoryLabel,
                    subtitle: context.l10n.loadingStatus,
                    onBack: () => Navigator.of(context).maybePop(),
                    onSearch: () => context.push('/search'),
                    onSort: () => SortBottomSheet.show(context),
                    onSelect: () {},
                  ),
                ),
              ),
        body: RefreshIndicator(
          onRefresh: () => handlePullToRefreshScan(context, ref),
          child: filesAsync.when(
            loading: () => isImageCategory
                ? const SkeletonImageGrid(itemCount: 18)
                : const SkeletonFileList(itemCount: 8),
            error: (error, _) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: DocErrorState(
                  message: context.l10n.errorGenericTitle,
                  onRetry: () => ref.invalidate(filesProvider(category)),
                ),
              ),
            ),
            data: (files) {
              if (files.isEmpty) {
                return Center(
                  child: DocEmptyState(
                    icon: isImageCategory
                        ? Icons.photo_library_outlined
                        : (category?.icon ?? Icons.description),
                    title: isImageCategory
                        ? context.l10n.emptyCategoryImagesTitle
                        : context.l10n.emptyCategoryDocsTitle,
                    message: isImageCategory
                        ? context.l10n.emptyCategoryImagesMessage
                        : context.l10n.emptyCategoryDocsMessage,
                  ),
                );
              }

              // --- IMAGE CATEGORY: 3-COLUMN THUMBNAIL GRID ---
              if (isImageCategory) {
                return GridView.builder(
                  padding: const EdgeInsets.all(4),
                  physics: const AlwaysScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: files.length,
                  itemBuilder: (context, index) {
                    final file = files[index];
                    final isSelected = selection.isSelected(file.path);

                    return ImageGridTile(
                      imageProvider: ResizeImage(
                        FileImage(File(file.path)),
                        width: 300,
                      ),
                      isSelected: isSelected,
                      isSelectionMode: selection.isSelectionMode,
                      onTap: () {
                        if (selection.isSelectionMode) {
                          selectionNotifier.toggle(file.path);
                        } else {
                          openDocument(context, ref, file);
                        }
                      },
                      onLongPress: () {
                        if (!selection.isSelectionMode) {
                          selectionNotifier.startSelection(file.path);
                        }
                      },
                    );
                  },
                );
              }

              // --- DOCUMENT CATEGORIES: LIST VIEW WITH NATIVE ADS ---
              final showAds = !selection.isSelectionMode;
              final totalCount =
                  showAds ? _totalItemCount(files.length) : files.length;

              return ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: totalCount,
                itemBuilder: (context, index) {
                  // In-feed Native Ad Slot (suppressed in selection mode)
                  if (showAds && _isAdIndex(index)) {
                    return const NativeAdRow(
                      ad: AdPlaceholderModel(
                        title: 'Clean Master Pro • 4.8★',
                        description: 'Speed up & protect storage',
                        ctaLabel: 'Install',
                        icon: Icons.cloud_sync,
                      ),
                    );
                  }

                  final fileIndex = showAds ? _fileIndex(index) : index;
                  final file = files[fileIndex];
                  final isSelected = selection.isSelected(file.path);

                  final isLast = fileIndex == files.length - 1;
                  return GroupedListItem(
                    isFirst: fileIndex == 0,
                    isLast: isLast,
                    child: FileRow(
                      showDivider: !isLast,
                      title: file.name,
                      metadata: FormatUtils.formatSubtitle(
                        file.modified,
                        file.sizeBytes,
                        context.l10n.localeName,
                      ),
                      category: file.category,
                      filePath: file.path,
                      isBookmarked: file.isBookmarked,
                      isSelectionMode: selection.isSelectionMode,
                      isSelected: isSelected,
                      onTap: () {
                        if (selection.isSelectionMode) {
                          selectionNotifier.toggle(file.path);
                        } else {
                          openDocument(context, ref, file);
                        }
                      },
                      onLongPress: () {
                        if (!selection.isSelectionMode) {
                          selectionNotifier.startSelection(file.path);
                        }
                      },
                      onToggleBookmark: () => ref
                          .read(fileActionsControllerProvider)
                          .toggleBookmark(file),
                      onOptions: () => FileOptionsSheet.show(context, file),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Custom SubAppBar displaying Category Title + File count with search, sort, and select icons.
class _CategorySubAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final VoidCallback onBack;
  final VoidCallback onSearch;
  final VoidCallback onSort;
  final VoidCallback onSelect;

  const _CategorySubAppBar({
    required this.title,
    required this.subtitle,
    required this.onBack,
    required this.onSearch,
    required this.onSort,
    required this.onSelect,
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
      leading: DocIconButton(
        icon: AppIcons.back,
        tooltip: context.l10n.tooltipBack,
        onPressed: onBack,
      ),
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: DocViewTypography.headlineSm.copyWith(
              color: tokens.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            subtitle,
            style: DocViewTypography.bodySm.copyWith(
              color: tokens.textSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
      actions: [
        DocIconButton(
          icon: AppIcons.search,
          tooltip: context.l10n.tooltipSearch,
          onPressed: onSearch,
        ),
        DocIconButton(
          icon: AppIcons.sort,
          tooltip: context.l10n.tooltipSortOptions,
          onPressed: onSort,
        ),
        DocIconButton(
          icon: AppIcons.selectAll,
          tooltip: context.l10n.tooltipSelectFiles,
          onPressed: onSelect,
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}
