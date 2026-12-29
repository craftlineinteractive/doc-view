import 'package:flutter/material.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/doc_view_colors.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../../core/theme/tool_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/text/fitted_label.dart';

/// A home screen widget the user can add. [id] is the name MainActivity.kt knows.
enum HomeWidgetKind {
  recentFiles('recent_files'),
  quickTools('quick_tools'),
  searchBar('search_bar'),
  hub('hub'),
  continueReading('continue_reading'),
  bookmarks('bookmarks');

  const HomeWidgetKind(this.id);

  final String id;

  /// The same split is in HomeWidgets.kt (premiumTitle).
  bool get isPremium => switch (this) {
        recentFiles || quickTools || searchBar => false,
        hub || continueReading || bookmarks => true,
      };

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
        quickTools || searchBar => l10n.widgetQuickToolsBadge,
        hub => l10n.widgetHubBadge,
        recentFiles || bookmarks || continueReading => l10n.widgetContinueBadge,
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
    (type: 'PDF', color: DocViewColors.pdfSolid, name: 'Rental agreement.pdf', info: '\u20662.4 MB\u2069'),
    (type: 'XLSX', color: DocViewColors.excelSolid, name: 'Budget.xlsx', info: '\u206686 KB\u2069'),
    (type: 'DOCX', color: DocViewColors.wordSolid, name: 'Resume.docx', info: '\u2066340 KB\u2069'),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return switch (kind) {
      HomeWidgetKind.recentFiles => _card(
          context,
          half: true,
          child: _files(
            context,
            _Tile(icon: AppIcons.history, color: ToolColors.mergePdf, size: 28),
            l10n.widgetRecentFilesTitle,
            _samples,
          ),
        ),
      HomeWidgetKind.bookmarks => _card(
          context,
          half: true,
          child: _files(
            context,
            _Tile(icon: AppIcons.bookmark, color: ToolColors.bookmark, size: 28),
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

  Widget _card(
    BuildContext context, {
    required Widget child,
    bool half = false,
  }) =>
      Container(
        width: half ? 170 : 320,
        padding: EdgeInsets.all(half ? 12 : 16),
        decoration: BoxDecoration(
          color: context.tokens.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: child,
      );

  Widget _title(BuildContext context, String text) => FittedLabel(
        text,
        minFontSize: 11,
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
          ],
        ),
        const SizedBox(height: 4),
        for (final sample in samples.take(2)) _file(context, sample, half: true),
      ],
    );
  }

  Widget _file(BuildContext context, _Sample sample, {bool half = false}) {
    final (:type, :color, :name, :info) = sample;
    final tokens = context.tokens;
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Container(
            width: half ? 28 : 34,
            height: half ? 28 : 34,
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
                fontSize: half ? 9 : 10,
                letterSpacing: 0,
              ),
            ),
          ),
          SizedBox(width: half ? 8 : 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: half ? 2 : 1,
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
        for (final (icon, color, label) in [
          (AppIcons.scanner, ToolColors.scanToPdf, l10n.notificationActionScan),
          (AppIcons.image, ToolColors.imageToPdf, l10n.toolImageToPdf),
          (AppIcons.search, ToolColors.managePages, l10n.notificationActionSearch),
          (Icons.cloud_upload_outlined, ToolColors.importFiles, l10n.widgetPreviewImport),
        ])
          Expanded(
            child: Column(
              children: [
                _Tile(icon: icon, color: color, size: 44),
                const SizedBox(height: 4),
                FittedLabel(
                  label,
                  minFontSize: 7.5,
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
              color: ToolColors.scanToPdf,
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
          color: DocViewColors.primaryBlue,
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
    required this.color,
    required this.size,
    this.radius,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double? radius;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius ?? size * 0.32),
        ),
        child: Icon(icon, size: size * 0.55, color: Colors.white),
      );
}
