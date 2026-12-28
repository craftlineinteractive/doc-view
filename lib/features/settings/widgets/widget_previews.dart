import 'package:flutter/material.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/doc_view_colors.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../../core/theme/tool_gradients.dart';
import '../../../l10n/app_localizations.dart';

/// A home screen widget the user can add. [id] is the name MainActivity.kt knows.
enum HomeWidgetKind {
  recentFiles('recent_files'),
  quickTools('quick_tools'),
  hub('hub'),
  continueReading('continue_reading'),
  bookmarks('bookmarks'),
  searchBar('search_bar');

  const HomeWidgetKind(this.id);

  final String id;

  String title(AppLocalizations l10n) => switch (this) {
        recentFiles => l10n.widgetRecentFilesTitle,
        quickTools => l10n.widgetQuickToolsTitle,
        hub => l10n.widgetHubTitle,
        continueReading => l10n.widgetContinueTitle,
        bookmarks => l10n.tabBookmarks,
        searchBar => l10n.widgetSearchBarTitle,
      };

  /// Size on the home screen in cells.
  String size(AppLocalizations l10n) => switch (this) {
        recentFiles || bookmarks => l10n.widgetRecentFilesBadge,
        quickTools || searchBar => l10n.widgetQuickToolsBadge,
        hub => l10n.widgetHubBadge,
        continueReading => l10n.widgetContinueBadge,
      };

  String description(AppLocalizations l10n) => switch (this) {
        recentFiles => l10n.widgetRecentFilesDesc,
        quickTools => l10n.widgetQuickToolsDesc,
        hub => l10n.widgetHubDesc,
        continueReading => l10n.widgetContinueDesc,
        bookmarks => l10n.widgetBookmarksDesc,
        searchBar => l10n.widgetSearchBarDesc,
      };
}

typedef _Sample = ({String type, Color color, String name, String info});

/// Picture of a widget as Android draws it from the layouts in res/layout.
class HomeWidgetPreview extends StatelessWidget {
  const HomeWidgetPreview({required this.kind, super.key});

  final HomeWidgetKind kind;

  static const List<_Sample> _samples = [
    (type: 'PDF', color: DocViewColors.pdfSolid, name: 'Rental agreement.pdf', info: '2.4 MB'),
    (type: 'XLSX', color: DocViewColors.excelSolid, name: 'Budget.xlsx', info: '86 KB'),
    (type: 'DOCX', color: DocViewColors.wordSolid, name: 'Resume.docx', info: '340 KB'),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return switch (kind) {
      HomeWidgetKind.recentFiles => _card(
          context,
          child: _files(
            context,
            _Tile(icon: AppIcons.history, gradient: ToolGradients.mergePdf, size: 28),
            l10n.widgetRecentFilesTitle,
            _samples,
          ),
        ),
      HomeWidgetKind.bookmarks => _card(
          context,
          child: _files(
            context,
            _Tile(icon: AppIcons.bookmark, gradient: ToolGradients.annotate, size: 28),
            l10n.tabBookmarks,
            _samples.reversed.toList(),
          ),
        ),
      HomeWidgetKind.quickTools => _card(context, child: _tools(context)),
      HomeWidgetKind.searchBar => _search(context, onCard: false),
      HomeWidgetKind.continueReading => _continueReading(context),
      HomeWidgetKind.hub => _card(
          context,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _search(context, onCard: true),
              const SizedBox(height: 14),
              _tools(context),
              const SizedBox(height: 12),
              _title(context, l10n.widgetRecentFilesTitle),
              for (final sample in _samples.take(2)) _file(context, sample),
            ],
          ),
        ),
    };
  }

  Widget _card(BuildContext context, {required Widget child}) => Container(
        width: 320,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.tokens.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: child,
      );

  Widget _title(BuildContext context, String text) => Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: DocViewTypography.titleMd.copyWith(
          color: context.tokens.textPrimary,
          fontWeight: FontWeight.w700,
        ),
      );

  Widget _files(
    BuildContext context,
    Widget tile,
    String title,
    List<_Sample> samples,
  ) {
    return Column(
      children: [
        Row(
          children: [
            tile,
            const SizedBox(width: 10),
            Expanded(child: _title(context, title)),
            CircleAvatar(
              radius: 16,
              backgroundColor: context.tokens.blueTint,
              child: Icon(
                Icons.search_rounded,
                size: 18,
                color: context.tokens.primaryBlue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        for (final sample in samples.take(2)) _file(context, sample),
      ],
    );
  }

  Widget _file(BuildContext context, _Sample sample) {
    final (:type, :color, :name, :info) = sample;
    final tokens = context.tokens;
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              type,
              style: DocViewTypography.labelXs.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 10,
                letterSpacing: 0,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DocViewTypography.bodyMd.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                Text(
                  info,
                  style: DocViewTypography.captionXs.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tools(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        for (final (icon, gradient, label) in [
          (AppIcons.scanner, ToolGradients.scanToPdf, l10n.notificationActionScan),
          (AppIcons.image, ToolGradients.imageToPdf, l10n.toolImageToPdf),
          (AppIcons.search, ToolGradients.managePages, l10n.notificationActionSearch),
          (Icons.cloud_upload_outlined, ToolGradients.importFiles, l10n.toolImportFiles),
        ])
          Expanded(
            child: Column(
              children: [
                _Tile(icon: icon, gradient: gradient, size: 44),
                const SizedBox(height: 4),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DocViewTypography.captionXs.copyWith(
                    color: context.tokens.textPrimary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _search(BuildContext context, {required bool onCard}) {
    final tokens = context.tokens;
    return Container(
      width: onCard ? null : 320,
      height: onCard ? 44 : 56,
      padding: const EdgeInsetsDirectional.only(start: 16, end: 6),
      decoration: BoxDecoration(
        color: onCard ? tokens.surfaceAlt : tokens.surface,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: tokens.primaryBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              context.l10n.widgetSearchBarHint,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DocViewTypography.bodyMd.copyWith(
                color: tokens.textSecondary,
              ),
            ),
          ),
          if (!onCard)
            const _Tile(
              icon: AppIcons.scanner,
              gradient: ToolGradients.scanToPdf,
              size: 44,
              radius: 22,
            ),
        ],
      ),
    );
  }

  Widget _continueReading(BuildContext context) => Container(
        width: 170,
        height: 170,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF4D94FF), Color(0xFF0F47B8)],
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _samples.first.type,
                    style: DocViewTypography.labelMd.copyWith(color: Colors.white),
                  ),
                ),
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: DocViewColors.primaryBlue,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              context.l10n.widgetContinueTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DocViewTypography.captionXs.copyWith(
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
            Text(
              _samples.first.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: DocViewTypography.titleMd.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      );
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.gradient,
    required this.size,
    this.radius,
  });

  final IconData icon;
  final LinearGradient gradient;
  final double size;
  final double? radius;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(radius ?? size * 0.32),
        ),
        child: Icon(icon, size: size * 0.55, color: Colors.white),
      );
}
