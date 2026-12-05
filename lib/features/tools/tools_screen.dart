import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/feature_flags.dart';
import '../../core/errors/app_errors.dart';
import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/doc_view_tokens.dart';
import '../../core/theme/doc_view_typography.dart';
import '../../core/utils/app_log.dart';
import '../../core/utils/document_scanner_facade.dart';
import '../../core/utils/file_ingest_helper.dart';
import '../../data/models/doc_file.dart';
import '../../data/services/billing/billing_providers.dart';
import '../../shared/widgets/buttons/doc_icon_button.dart';
import '../../shared/widgets/modals/monthly_limit_sheet.dart';
import '../../shared/widgets/navigation/doc_scaffold.dart';
import '../providers/providers.dart';
import 'image_list_editor_screen.dart';
import 'merge_screen.dart';
import 'services/print_pdf_service.dart';
import 'split_screen.dart';
import 'tool_registry.dart';
import 'widgets/created_by_you_section.dart';
import 'widgets/merge_pdf_picker_screen.dart';
import 'widgets/split_picker_screen.dart';
import 'widgets/tool_file_picker_screen.dart';
import 'widgets/tool_grid_tile.dart';

/// Tools tab organizing PDF creation, manipulation, management, and auxiliary
/// tools in a reference-density 4-column responsive grid with localized headers.
class ToolsScreen extends ConsumerWidget {
  const ToolsScreen({super.key});

  int _calculateColumnCount(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final textScale = mediaQuery.textScaler.scale(1.0);
    if (textScale >= 2.0) {
      return 2;
    } else if (textScale > 1.3 || width < 340) {
      return 3;
    }
    return 4;
  }

  Future<void> _onImageToPdf(BuildContext context) async {
    final pickedFiles = await FilePicker.pickFiles(
      type: FileType.image,
    );

    if (pickedFiles.isNotEmpty && context.mounted) {
      final paths = pickedFiles
          .map((f) => f.path)
          .whereType<String>()
          .where((p) => p.isNotEmpty)
          .toList();
      if (paths.isNotEmpty) {
        final ingested = await FileIngestHelper.ingestAll(paths, subDir: 'images');
        if (ingested.isNotEmpty && context.mounted) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ImageListEditorScreen(
                initialImagePaths: ingested,
                defaultNamePrefix: 'Images',
                isScannerSource: false,
              ),
            ),
          );
        }
      }
    }
  }

  Future<void> _onScanToPdf(BuildContext context) async {
    try {
      final scans = await DocumentScannerFacade.getPictures();
      if (scans != null && scans.isNotEmpty && context.mounted) {
        final ingested = await FileIngestHelper.ingestAll(scans, subDir: 'scans');
        if (ingested.isNotEmpty && context.mounted) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ImageListEditorScreen(
                initialImagePaths: ingested,
                defaultNamePrefix: 'Scan',
                isScannerSource: true,
              ),
            ),
          );
        }
      }
    } catch (e, st) {
      AppLog.e('Tools', 'scan_to_pdf_failed', e, st);
      if (context.mounted) {
        final err = '${context.l10n.importFailedError}\n${context.l10n.errorCodeLabel('SCAN_FAILED')}';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(err),
          ),
        );
      }
    }
  }

  Future<void> _onAddText(BuildContext context) async {
    final title = context.l10n.toolAddText;
    while (context.mounted) {
      if (!context.mounted) break;
      final picked = await ToolFilePickerScreen.pickSingle(
        context,
        title: title,
      );

      if (picked == null || !context.mounted) break;

      await context.push(
        '/tools/add-text',
        extra: {'filePath': picked.path},
      );
    }
  }

  Future<void> _onSign(BuildContext context) async {
    final title = context.l10n.toolSign;
    while (context.mounted) {
      if (!context.mounted) break;
      final picked = await ToolFilePickerScreen.pickSingle(
        context,
        title: title,
      );

      if (picked == null || !context.mounted) break;

      await context.push(
        '/tools/sign',
        extra: {'filePath': picked.path},
      );
    }
  }

  Future<void> _onManagePages(BuildContext context) async {
    final title = context.l10n.toolPickerTitleSelectPdf;
    final actionLabel = context.l10n.toolPickerActionManage;
    while (context.mounted) {
      if (!context.mounted) break;
      final picked = await ToolFilePickerScreen.pickSingle(
        context,
        title: title,
        actionLabel: actionLabel,
      );

      if (picked == null || !context.mounted) break;

      await context.push(
        '/pdf-pages',
        extra: picked,
      );
    }
  }

  Future<void> _onMergePdf(BuildContext context) async {
    final title = context.l10n.toolPickerTitleSelectPdfs;
    while (context.mounted) {
      if (!context.mounted) break;
      final picked = await MergePdfPickerScreen.pick(
        context,
        title: title,
        minSelection: 2,
      );

      if (picked == null || picked.length < 2 || !context.mounted) break;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => MergeScreen(initialFiles: picked),
        ),
      );
    }
  }

  Future<void> _onSplitPdf(BuildContext context) async {
    while (context.mounted) {
      if (!context.mounted) break;
      final picked = await SplitPickerScreen.pick(context);

      if (picked == null || !context.mounted) break;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => SplitScreen(file: picked),
        ),
      );
    }
  }

  Future<void> _onImportFiles(BuildContext context, WidgetRef ref) async {
    try {
      final count = await ref.read(importServiceProvider).importFiles();
      ref.invalidate(categoryCountsProvider);
      ref.invalidate(filesProvider);

      if (count > 0 && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.filesImportedSuccess(count)),
            action: SnackBarAction(
              label: context.l10n.toolsImportActionView,
              onPressed: () {
                if (context.mounted) {
                  context.go('/home');
                }
              },
            ),
          ),
        );
      }
    } catch (e, st) {
      AppLog.e('Tools', 'import_files_failed', e, st);
      if (context.mounted) {
        final err = '${context.l10n.importFailedError}\n${context.l10n.errorCodeLabel('IMPORT_FAILED')}';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(err),
          ),
        );
      }
    }
  }

  Future<void> _onPrintPdf(BuildContext context, WidgetRef ref) async {
    final picked = await ToolFilePickerScreen.pickSingle(
      context,
      title: context.l10n.toolPickerTitleSelectPdf,
      actionLabel: context.l10n.toolPickerActionPrint,
    );

    if (picked != null && context.mounted) {
      final allowed = await ToolQuotaGuard.checkOrShowLimit(context, ref);
      if (!allowed || !context.mounted) return;
      try {
        final cached = await FileIngestHelper.ingestToCache(picked.path, subDir: 'print_inputs');
        final targetDoc = DocFile(
          path: cached.path,
          name: picked.name,
          extension: picked.extension,
          sizeBytes: picked.sizeBytes,
          modified: picked.modified,
          category: picked.category,
        );
        const printService = PrintPdfService();
        await printService.printDocument(targetDoc);
        await ToolQuotaGuard.recordSuccessUse(ref);
      } on PrintPdfException catch (e, st) {
        AppLog.e('Tools', 'print_pdf_failed', e, st);
        if (context.mounted) {
          final err = '${e.reason.localizedMessage(context)}\n${context.l10n.errorCodeLabel(e.reason.name.toUpperCase())}';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(err),
            ),
          );
        }
      } catch (e, st) {
        AppLog.e('Tools', 'print_pdf_failed', e, st);
        if (context.mounted) {
          final err = '${context.l10n.printPdfErrorFailed}\n${context.l10n.errorCodeLabel('PRINT_FAILED')}';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(err),
            ),
          );
        }
      }
    }
  }

  Future<void> _handleToolTap(BuildContext context, WidgetRef ref, ToolDef tool) async {
    if (tool.countsTowardQuota) {
      final allowed = await ToolQuotaGuard.checkOrShowLimit(context, ref);
      if (!allowed || !context.mounted) return;
    }

    switch (tool.id) {
      case 'image_to_pdf':
        await _onImageToPdf(context);
        break;
      case 'scan_to_pdf':
        await _onScanToPdf(context);
        break;
      case 'add_text':
        await _onAddText(context);
        break;
      case 'sign':
        await _onSign(context);
        break;
      case 'manage_pages':
        await _onManagePages(context);
        break;
      case 'merge_pdf':
        await _onMergePdf(context);
        break;
      case 'split_pdf':
        await _onSplitPdf(context);
        break;
      case 'import_files':
        await _onImportFiles(context, ref);
        break;
      case 'print_pdf':
        await _onPrintPdf(context, ref);
        break;
      default:
        if (tool.route != null) {
          await context.push(tool.route!);
        }
        break;
    }
  }

  Widget _buildSectionGrid(
    BuildContext context,
    WidgetRef ref,
    List<ToolDef> tools,
    int columnCount,
  ) {
    if (tools.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalSpacing = (columnCount - 1) * 8.0;
        final itemWidth = (constraints.maxWidth - totalSpacing) / columnCount;

        return Wrap(
          spacing: 8,
          runSpacing: 12,
          children: tools.map((tool) {
            return SizedBox(
              width: itemWidth,
              child: ToolGridTile(
                key: Key('tool_${tool.id}'),
                tool: tool,
                onTap: () => _handleToolTap(context, ref, tool),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.tokens;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final overlineColor = isDark ? tokens.interactiveBlue : tokens.primaryBlue;
    final sectionColor = isDark ? tokens.sectionHeader : const Color(0xFF5A6275);
    final columnCount = _calculateColumnCount(context);

    final convertTools = getToolsForSection(ToolSection.convertAndCreate);
    final editTools = getToolsForSection(ToolSection.editAndManage);
    final otherTools = getToolsForSection(ToolSection.others);
    final isPremium = ref.watch(isPremiumProvider);
    final locksActive = ref.watch(locksActiveProvider);
    final remainingUses = ref.watch(remainingToolUsesProvider);
    final usageLimit = ref.read(toolUsageControllerProvider).monthlyLimit;
    final showQuotaBanner = locksActive && !isPremium;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        context.go('/home');
      },
      child: DocScaffold(
        applyHeaderGradient: true,
        showDockedBanner: true,
        isAdLoaded: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 20,
        toolbarHeight: (kToolbarHeight * MediaQuery.textScalerOf(context).scale(1.0)).clamp(56.0, 96.0),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              context.l10n.toolsWorkspaceOverline,
              style: DocViewTypography.captionXs.copyWith(
                color: overlineColor,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              context.l10n.toolsTitle,
              style: DocViewTypography.headlineLg.copyWith(
                fontFamily: 'SpaceGrotesk',
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: tokens.textPrimary,
              ),
            ),
          ],
        ),
        actions: [
          if (premiumEnabled)
            DocIconButton(
              key: const Key('tools_crown_button'),
              icon: AppIcons.crown,
              color: isPremium ? tokens.primaryBlue : tokens.premiumGold,
              tooltip: context.l10n.premiumTooltip,
              onPressed: () => context.push('/premium'),
            ),
          DocIconButton(
            icon: AppIcons.search,
            tooltip: context.l10n.tooltipSearch,
            onPressed: () => context.push('/search'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showQuotaBanner) ...[
              _MonthlyQuotaBanner(
                remaining: remainingUses,
                limit: usageLimit,
                onUpgrade: () => context.push('/premium'),
              ),
              const SizedBox(height: 16),
            ],
            // Section 1: Convert & Create
            if (convertTools.isNotEmpty) ...[
              Text(
                getSectionHeaderTitle(ToolSection.convertAndCreate, context.l10n),
                style: DocViewTypography.captionXs.copyWith(
                  color: sectionColor,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 10),
              _buildSectionGrid(context, ref, convertTools, columnCount),
              const SizedBox(height: 24),
            ],

            // Section 2: Edit & Manage
            if (editTools.isNotEmpty) ...[
              Text(
                getSectionHeaderTitle(ToolSection.editAndManage, context.l10n),
                style: DocViewTypography.captionXs.copyWith(
                  color: sectionColor,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 10),
              _buildSectionGrid(context, ref, editTools, columnCount),
              const SizedBox(height: 24),
            ],

            // Section 3: Others
            if (otherTools.isNotEmpty) ...[
              Text(
                getSectionHeaderTitle(ToolSection.others, context.l10n),
                style: DocViewTypography.captionXs.copyWith(
                  color: sectionColor,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 10),
              _buildSectionGrid(context, ref, otherTools, columnCount),
              const SizedBox(height: 28),
            ],

            // Section 4: Created by you
            CreatedByYouSection(
              onSeeAll: () => context.push('/tools/created'),
            ),
          ],
        ),
      ),
    ),
  );
}
}

class _MonthlyQuotaBanner extends StatelessWidget {
  const _MonthlyQuotaBanner({
    required this.remaining,
    required this.limit,
    required this.onUpgrade,
  });

  final int remaining;
  final int limit;
  final VoidCallback onUpgrade;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    final exhausted = remaining <= 0;

    return Material(
      color: exhausted
          ? tokens.premiumGold.withValues(alpha: 0.14)
          : tokens.primaryBlue.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        key: const Key('tools_monthly_quota_banner'),
        onTap: onUpgrade,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: exhausted
                  ? tokens.premiumGold.withValues(alpha: 0.4)
                  : tokens.primaryBlue.withValues(alpha: 0.2),
            ),
          ),
          child: Row(
            children: [
              Icon(
                exhausted ? AppIcons.crown : Icons.bolt_rounded,
                size: 18,
                color: exhausted ? tokens.premiumGold : tokens.primaryBlue,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  exhausted
                      ? l10n.toolQuotaExhaustedBanner
                      : l10n.toolQuotaRemainingBanner(remaining, limit),
                  style: DocViewTypography.bodySm.copyWith(
                    color: tokens.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: tokens.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
