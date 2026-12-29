import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/feature_flags.dart';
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
import '../../shared/widgets/tabs/doc_tabs_and_filters.dart';
import '../../shared/widgets/tiles/file_and_folder_rows.dart';
import '../files/controllers/selection_controller.dart';
import '../files/open_document.dart';
import '../files/widgets/file_options_sheet.dart';
import '../providers/providers.dart';
import '../tools/widgets/tool_progress_dialog.dart';

/// Screen allowing full-text search across document names with live category filters,
/// persistent recent search history, match highlighting, and native ads at slot 6.
/// Implements all 5 states matching mockup 03_search/01_search_states.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final initialQuery = ref.read(searchQueryProvider);
    _controller = TextEditingController(text: initialQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    ref.read(searchQueryProvider.notifier).setQuery(value);
  }

  void _submitSearch(String value) {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty) {
      ref.read(recentSearchesProvider.notifier).addSearch(trimmed);
    }
  }

  void _onClear() {
    _controller.clear();
    ref.read(searchQueryProvider.notifier).clear();
  }

  void _applyRecentSearch(String search) {
    _controller.text = search;
    ref.read(searchQueryProvider.notifier).setQuery(search);
    ref.read(recentSearchesProvider.notifier).addSearch(search);
  }

  void _showBatchDeleteDialog(List<DocFile> selectedFiles) {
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

                  if (showProgress && mounted) {
                    Navigator.of(context, rootNavigator: true).pop();
                  }

                  ref.read(selectionProvider.notifier).clear();

                  if (!mounted) return;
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
                                if (mounted) {
                                  context.push('/tools/recycle-bin');
                                }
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
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final currentCategory = ref.watch(searchCategoryProvider);
    final query = ref.watch(searchQueryProvider);
    final searchResultsAsync = ref.watch(searchResultsProvider);
    final selection = ref.watch(selectionProvider);
    final selectionNotifier = ref.read(selectionProvider.notifier);
    final recentSearchesAsync = ref.watch(recentSearchesProvider);
    final recentSearches = recentSearchesAsync.value ?? const <String>[];

    final isTyping = query.trim().isNotEmpty;

    return PopScope(
      canPop: !selection.isSelectionMode,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        selectionNotifier.clear();
      },
      child: DocScaffold(
        showDockedBanner: false, // Strictly NO docked banner on Search screen
        appBar: selection.isSelectionMode
            ? DocSelectionAppBar(
                selectedCount: selection.count,
                totalCount: (searchResultsAsync.value ?? []).length,
                onCancel: selectionNotifier.clear,
                onSelectAll: () {
                  final files = searchResultsAsync.value ?? [];
                  if (selection.count == files.length) {
                    selectionNotifier.clear();
                  } else {
                    selectionNotifier
                        .selectAll(files.map((f) => f.path).toList());
                  }
                },
                onDelete: selection.count == 0
                    ? null
                    : () {
                        final files = searchResultsAsync.value ?? [];
                        final selected = files
                            .where((f) => selection.isSelected(f.path))
                            .toList();
                        _showBatchDeleteDialog(selected);
                      },
              )
            : PreferredSize(
                preferredSize: const Size.fromHeight(114),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Search Input Bar
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 6),
                        child: Row(
                          children: [
                            DocIconButton(
                              icon: AppIcons.back,
                              tooltip: context.l10n.tooltipBack,
                              onPressed: () => Navigator.of(context).maybePop(),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Container(
                                height: 48,
                                decoration: BoxDecoration(
                                  color: tokens.surface,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const SizedBox(width: 14),
                                    Icon(
                                      AppIcons.search,
                                      size: 20,
                                      color: isTyping
                                          ? tokens.primaryBlue
                                          : tokens.textSecondary,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: TextField(
                                        controller: _controller,
                                        focusNode: _focusNode,
                                        autofocus: true,
                                        style: DocViewTypography.bodyLg.copyWith(
                                          color: tokens.textPrimary,
                                        ),
                                        onChanged: _onQueryChanged,
                                        onSubmitted: _submitSearch,
                                        decoration: InputDecoration(
                                          hintText: context.l10n.searchHint,
                                          hintStyle: DocViewTypography.bodyMd
                                              .copyWith(
                                            color: tokens.textSecondary,
                                          ),
                                          filled: false,
                                          border: InputBorder.none,
                                          enabledBorder: InputBorder.none,
                                          focusedBorder: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                      ),
                                    ),
                                    if (query.isNotEmpty)
                                      IconButton(
                                        icon: const Icon(AppIcons.close, size: 18),
                                        color: tokens.textSecondary,
                                        tooltip: context.l10n.tooltipClearSearch,
                                        onPressed: _onClear,
                                      ),
                                    const SizedBox(width: 6),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Category Filter Chips
                      DocFilterChipRow(
                        selectedCategory: currentCategory,
                        onSelected: (cat) {
                          ref
                              .read(searchCategoryProvider.notifier)
                              .setCategory(cat);
                        },
                      ),
                      Container(height: 1, color: tokens.hairline),
                    ],
                  ),
                ),
              ),
        body: Builder(
          builder: (context) {
            // STATE 2: EMPTY QUERY (Recent searches or initial prompt)
            if (!isTyping) {
              if (recentSearches.isNotEmpty) {
                return ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: [
                    Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.l10n.searchRecentSearchesHeader,
                            style: DocViewTypography.labelXs.copyWith(
                              color: tokens.sectionHeader,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              ref
                                  .read(recentSearchesProvider.notifier)
                                  .clearAll();
                            },
                            child: Text(
                              context.l10n.actionClear,
                              style: DocViewTypography.labelMd.copyWith(
                                color: tokens.primaryBlue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ...recentSearches.map((item) {
                      return ListTile(
                        leading: Icon(
                          AppIcons.history,
                          size: 20,
                          color: tokens.textSecondary,
                        ),
                        title: Text(
                          item,
                          style: DocViewTypography.bodyMd.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                        trailing: Icon(
                          Icons.north_west,
                          size: 16,
                          color: tokens.textSecondary,
                        ),
                        onTap: () => _applyRecentSearch(item),
                      );
                    }),
                  ],
                );
              }

              // Idle empty state with prompt
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: tokens.surface,
                          shape: BoxShape.circle,
                          border: Border.all(color: tokens.hairline),
                        ),
                        child: Icon(
                          AppIcons.search,
                          size: 32,
                          color: tokens.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        context.l10n.searchPromptTitle,
                        style: DocViewTypography.titleMd.copyWith(
                          color: tokens.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        context.l10n.searchPromptMessage,
                        textAlign: TextAlign.center,
                        style: DocViewTypography.bodySm.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            // STATE 4: SKELETON LOADING
            return searchResultsAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: SkeletonFileList(itemCount: 6),
              ),
              error: (error, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: DocErrorState(
                    message: context.l10n.searchError,
                    onRetry: () => ref.invalidate(searchResultsProvider),
                  ),
                ),
              ),
              // STATE 1 & 3: ACTIVE RESULTS OR NO RESULTS
              data: (files) {
                // STATE 3: NO RESULTS FOUND
                if (files.isEmpty) {
                  return DocEmptyState(
                    icon: AppIcons.search,
                    title: context.l10n.searchNoResultsTitle,
                    message: context.l10n.searchNoResultsMessage,
                  );
                }

                // STATE 1: TYPING STATE MATCHES WITH HIGHLIGHTING
                // Native ad placeholder strictly at result position 6 (after 5 items, index 5), suppressed in selection mode
                final hasAd = !selection.isSelectionMode && files.length >= 5;
                final totalItems = files.length + (hasAd ? 1 : 0);

                return ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  itemCount: totalItems,
                  itemBuilder: (context, index) {
                    if (hasAd && index == 5) {
                      return const NativeAdRow(
                        ad: AdPlaceholderModel(
                          title: 'Clean Master Pro • 4.8★',
                          description: 'Speed up & protect storage',
                          ctaLabel: 'Install',
                          icon: Icons.cloud_sync,
                        ),
                      );
                    }

                    final fileIndex = (hasAd && index > 5) ? index - 1 : index;
                    final file = files[fileIndex];
                    final isSelected = selection.isSelected(file.path);

                    final isLast = fileIndex == files.length - 1;
                    return GroupedListItem(
                      isFirst: fileIndex == 0,
                      isLast: isLast,
                      child: FileRow(
                        showDivider: !isLast,
                        title: file.name,
                        highlightQuery: query, // Bold primary blue matching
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
                            _submitSearch(query);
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
            );
          },
        ),
      ),
    );
  }
}
