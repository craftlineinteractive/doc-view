import 'dart:async';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:offline_document_viewer/offline_document_viewer.dart';
import 'package:open_filex/open_filex.dart';

import '../../core/utils/external_activity_guard.dart';
import '../../core/theme/app_icons.dart';
import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/doc_view_colors.dart';
import '../../core/theme/doc_view_tokens.dart';
import '../../core/theme/doc_view_typography.dart';
import '../../core/utils/app_log.dart';
import '../../core/utils/format_utils.dart';
import '../../data/models/doc_file.dart';
import '../../data/models/document_edit.dart';
import '../../data/services/edit/paragraph_editor.dart';
import '../../shared/widgets/buttons/doc_buttons.dart';
import '../../shared/widgets/reader/reader_bottom_row.dart';
import '../../shared/widgets/reader/reader_loading.dart';
import '../../shared/widgets/reader/reader_orientation.dart';
import '../../shared/widgets/reader/reader_search_bar.dart';
import '../providers/providers.dart';
import 'edit/edit_flow.dart';
import 'edit/edit_panel.dart';
import 'edit/edit_session_controller.dart';
import 'edit/edit_top_bar.dart';
import 'edit/paragraph_panel.dart';
import 'edit/styled_text_controller.dart';
import 'widgets/office_outline_sheet.dart';
import 'widgets/viewer_more_sheet.dart';

/// Full-featured, offline Office document viewer supporting Word, Excel, and PowerPoint files.
///
/// Wraps [DocumentView] from `offline_document_viewer`. Keeps `offline_document_viewer`
/// strictly isolated to this file.
class OfficeViewerScreen extends ConsumerStatefulWidget {
  const OfficeViewerScreen({
    required this.file,
    super.key,
  });

  final DocFile file;

  @override
  ConsumerState<OfficeViewerScreen> createState() => _OfficeViewerScreenState();
}

class _OfficeViewerScreenState extends ConsumerState<OfficeViewerScreen> {
  late final DocumentViewController _controller;
  late final ReaderOrientationController _orientationController;
  late DocumentSource _source;
  final TextEditingController _searchController = TextEditingController();

  bool _isSearching = false;
  bool _showChrome = true;
  bool _dismissedLegacyBanner = false;
  bool _dismissedTruncatedBanner = false;
  DocumentInfo? _lastInfo;
  int _lastSearchHits = 0;
  int? _lastCurrentHit;

  EditSessionController? _session;

  /// The paragraph that is open in the panel.
  ({EditableParagraph paragraph, StyledTextController text})? _open;

  /// The version of the document that the page shows, and the one it should
  /// show. Null for the file as it is on the phone.
  Uint8List? _drawn;
  Uint8List? _wanted;
  bool _isDrawing = false;

  @override
  void initState() {
    super.initState();
    _source = DocumentSource.file(widget.file.path);
    _controller = DocumentViewController();
    _controller.addListener(_onControllerChanged);
    _orientationController = ReaderOrientationController();
  }

  @override
  void didUpdateWidget(OfficeViewerScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.file.path != widget.file.path) {
      _source = DocumentSource.file(widget.file.path);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    _searchController.dispose();
    _orientationController.dispose();
    _session?.removeListener(_onSessionChanged);
    _open?.text.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    if (!mounted) return;
    if (_controller.info != _lastInfo ||
        _controller.searchHits != _lastSearchHits ||
        _controller.currentHit != _lastCurrentHit) {
      _lastInfo = _controller.info;
      _lastSearchHits = _controller.searchHits;
      _lastCurrentHit = _controller.currentHit;
      setState(() {});
    }
  }

  void _startSearch() {
    setState(() {
      _isSearching = true;
      _showChrome = true;
    });
  }

  void _stopSearch() {
    _searchController.clear();
    _controller.search('');
    setState(() {
      _isSearching = false;
    });
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      _controller.search('');
    } else {
      _controller.search(query.trim());
    }
  }

  /// Only the formats of [ParagraphEditor]: a workbook comes here when the
  /// spreadsheet viewer can't show it, and has no paragraphs.
  static bool _canEdit(String extension) =>
      canEditFormat(extension) &&
      const {'docx', 'docm', 'pptx', 'pptm'}.contains(extension.toLowerCase());

  Future<void> _startEditing(DocFile file) async {
    // Not while the page is loading. A file that can't be shown goes on: the
    // person then reads why it can't be edited either.
    if (_controller.info == null && _controller.failure == null) return;
    final session = await startEditing(context, ref, file);
    if (session == null) return;
    if (!mounted) return session.dispose();
    if (_controller.info == null) {
      session.dispose();
      return showEditMessage(context, context.l10n.editUnavailable);
    }
    session
      ..addListener(_onSessionChanged)
      ..openInput = _openInput;
    setState(() {
      _session = session;
      _showChrome = true;
      _drawn = null;
    });
    unawaited(_controller.setEditing(true));
    // The edits of a restored draft.
    if (session.edits.isNotEmpty) unawaited(_draw(session.bytes));
  }

  void _onSessionChanged() {
    final session = _session;
    if (session == null || session.isBusy) return;
    if (session.edits.isEmpty && _drawn == null && !_isDrawing) return;
    unawaited(_draw(session.bytes));
  }

  /// Shows [bytes]. Of several versions in a short time only the last one is
  /// drawn.
  Future<void> _draw(Uint8List bytes) async {
    _wanted = bytes;
    if (_isDrawing) return;
    _isDrawing = true;
    try {
      while (mounted && !identical(_drawn, _wanted)) {
        final next = _wanted!;
        try {
          await _controller.replaceBytes(next);
        } on DocumentFailure catch (e, st) {
          AppLog.e('Edit', 'draw_failed', e, st);
          if (!mounted) return;
          showEditMessage(context, context.l10n.editPartLocked);
          // Back to what the page still shows.
          final session = _session;
          if (session != null && session.canUndo) await session.undo();
          _drawn = _wanted = session?.bytes ?? next;
          return;
        }
        _drawn = next;
      }
    } finally {
      _isDrawing = false;
    }
  }

  Future<void> _onEditTap(String id, String shownText) async {
    final session = _session;
    if (session == null || _open?.paragraph.id == id) return;
    if (id.isEmpty) {
      if (_open == null) showEditMessage(context, context.l10n.editPartLocked);
      return;
    }
    // An older version of the text may be on the screen.
    final isOld = _isDrawing || session.isBusy;
    await _takeInput();
    if (!mounted || _session != session) return;
    final EditableParagraph paragraph;
    try {
      paragraph = await _openParagraph(
        session.editor as ParagraphEditor,
        id,
        shownText,
        session.edits,
      );
    } on EditRefused catch (_) {
      if (!mounted || isOld) return;
      unawaited(_controller.setEditing(true));
      return showEditMessage(context, context.l10n.editPartLocked);
    }
    if (!mounted || _session != session || _open != null) return;
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    setState(() {
      _open = (
        paragraph: paragraph,
        text: StyledTextController(
          paragraph.runs,
          paragraph.atomLabels,
          emptyLook: paragraph.emptyLook,
        ),
      );
    });
  }

  static Future<EditableParagraph> _openParagraph(
    ParagraphEditor editor,
    String id,
    String shownText,
    List<DocumentEdit> edits,
  ) =>
      Isolate.run(() => editor.open(id, shownText, edits));

  void _closePanel() {
    final open = _open;
    if (open == null) return;
    setState(() => _open = null);
    // The panel still uses it in this frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => open.text.dispose());
    // Takes the mark off the paragraph.
    if (_session != null) unawaited(_controller.setEditing(true));
  }

  bool get _hasInput {
    final open = _open;
    return open != null && !listEquals(open.text.runs, open.paragraph.runs);
  }

  DocumentEdit? _openInput() => _hasInput
      ? SetParagraph(_open!.paragraph.id, _open!.text.runs)
      : null;

  /// Closes the panel and hands its text to the session.
  Future<bool> _takeInput() async {
    final open = _open;
    final session = _session;
    if (open == null || session == null) return true;
    final hasInput = _hasInput;
    final edit = SetParagraph(open.paragraph.id, open.text.runs);
    _closePanel();
    if (!hasInput) return true;
    try {
      await session.add(edit);
      return true;
    } on EditRefused catch (_) {
      if (mounted) showEditMessage(context, context.l10n.editPartLocked);
      return false;
    }
  }

  void _endEditing() {
    final session = _session;
    if (session == null) return;
    session.removeListener(_onSessionChanged);
    _closePanel();
    setState(() => _session = null);
    unawaited(_controller.setEditing(false));
    // With a saved copy, that one is opening in place of this screen.
    if (session.saved == null && (_drawn != null || _isDrawing)) {
      unawaited(_draw(session.editor.apply(const [])));
    }
  }

  void _toggleChrome() {
    if (_isSearching || _session != null) return;
    setState(() {
      _showChrome = !_showChrome;
    });
  }

  void _showOutlineBottomSheet(BuildContext context, List<String> outline) {
    OfficeOutlineSheet.show(
      context,
      outline: outline,
      currentPosition: _controller.position,
      onSectionSelected: (index) => _controller.goTo(index),
    );
  }

  @override
  Widget build(BuildContext context) => EditScope(
        session: _session,
        onEnded: _endEditing,
        onBeforeLeave: _takeInput,
        child: _buildScreen(context),
      );

  Widget _buildScreen(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Watch filesProvider to reflect bookmark state in real-time
    final currentFile =
        ref.watch(fileRecordProvider(widget.file.path)).value ?? widget.file;

    final outline = _controller.info?.outline ?? const <String>[];
    final isTruncated = _controller.info?.truncated ?? false;

    final ext = widget.file.name.contains('.')
        ? widget.file.name.split('.').last.toLowerCase()
        : '';
    // Formats that are shown without their exact page layout.
    final isSimplifiedView = const {
      'doc', 'ppt', 'xls', 'rtf', 'odt', 'ods', 'odp', //
    }.contains(ext);

    // Banner color tokens
    final legacyBg =
        isDark ? const Color(0xFF2A2518) : const Color(0xFFFFF8E1);
    final legacyFg =
        isDark ? const Color(0xFFE8C860) : const Color(0xFF8A6D00);

    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    final session = _session;
    final open = _open;
    // Builds again when the keyboard opens or closes.
    final hasKeyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
    final isTight =
        open != null && hasKeyboard && EditPanel.isTight(context);
    final showsTopBar = (_showChrome || _isSearching) && !isTight;

    return Scaffold(
      backgroundColor: tokens.readerCanvas,
      body: Stack(
        children: [
          // 1. Reading Body with optional banners
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _toggleChrome,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Animated spacer matching top chrome height when visible
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    height: showsTopBar
                        ? topInset + 60
                        : (isTight ? topInset : 0),
                  ),

                  // 1. Simplified view banner (older and OpenDocument files)
                  if (isSimplifiedView && !_dismissedLegacyBanner)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      color: legacyBg,
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color: legacyFg,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              l10n.viewerLegacyFormatBanner,
                              style: DocViewTypography.bodySm.copyWith(
                                color: legacyFg,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _dismissedLegacyBanner = true;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Icon(
                                Icons.close_rounded,
                                size: 16,
                                color: legacyFg,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // 2. Truncation banner (large spreadsheet)
                  if (isTruncated && !_dismissedTruncatedBanner)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      color: tokens.blueTint,
                      child: Row(
                        children: [
                          Icon(
                            Icons.table_rows_rounded,
                            size: 18,
                            color: tokens.primaryBlue,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              l10n.viewerSpreadsheetTruncatedBanner,
                              style: DocViewTypography.bodySm.copyWith(
                                color: tokens.primaryBlue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _dismissedTruncatedBanner = true;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Icon(
                                Icons.close_rounded,
                                size: 16,
                                color: tokens.primaryBlue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // 3. Document View
                  Expanded(
                    child: DocumentView(
                      source: _source,
                      controller: _controller,
                      onTap: _toggleChrome,
                      onEditTap: _onEditTap,
                      bottomInset: ReaderBottomRow.coveredHeight(bottomInset),
                      placeholderBuilder: (_) => const ReaderLoading(),
                      errorBuilder: (context, failure) {
                        return _buildErrorState(context, failure, tokens, l10n);
                      },
                    ),
                  ),
                  if (open != null)
                    ParagraphPanel(
                      key: ObjectKey(open.text),
                      controller: open.text,
                      onCancel: _closePanel,
                      onDone: _takeInput,
                    )
                  else if (session != null)
                    const EditHintBar(),
                ],
              ),
            ),
          ),

          // 2. Animated Top Bar / Search Bar
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            top: showsTopBar ? 0 : -(100 + topInset),
            left: 0,
            right: 0,
            child: session != null
                ? ListenableBuilder(
                    listenable: Listenable.merge([session, open?.text]),
                    builder: (context, _) => EditTopBar(
                      session: session,
                      hasInput: _hasInput,
                      onBeforeAction: _takeInput,
                    ),
                  )
                : _isSearching
                ? ReaderSearchBar(
                    controller: _searchController,
                    onQueryChanged: _onSearchChanged,
                    onClose: _stopSearch,
                    onClear: () {
                      _searchController.clear();
                      _controller.search('');
                    },
                    currentMatchIndex: _controller.currentHit,
                    totalMatches: _controller.searchHits,
                    onPrevMatch: () => _controller.searchStep(-1),
                    onNextMatch: () => _controller.searchStep(1),
                  )
                : _buildTopBar(tokens, l10n, isDark, topInset, currentFile, outline, ext),
          ),

          // 3. Animated Floating Bottom Toolbar ([ReaderBottomRow])
          if (session == null) AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            bottom: ReaderBottomRow.bottomOffset(
              visible: _showChrome,
              bottomInset: bottomInset,
            ),
            left: ReaderBottomRow.sideMargin,
            right: ReaderBottomRow.sideMargin,
            child: ReaderBottomRow(
              items: [
                if (_canEdit(currentFile.extension))
                  ReaderBottomRowItem(
                    icon: AppIcons.edit,
                    label: l10n.editAction,
                    tooltip: l10n.editAction,
                    onTap: () => _startEditing(currentFile),
                  ),
                // 1. Rotate
                ReaderBottomRowItem(
                  icon: Icons.screen_rotation_outlined,
                  label: l10n.readerActionRotate,
                  tooltip: l10n.readerActionRotate,
                  onTap: () => _orientationController.toggle(context),
                ),
                // 2. Search
                ReaderBottomRowItem(
                  icon: Icons.search_rounded,
                  label: l10n.readerActionSearch,
                  tooltip: l10n.readerActionSearch,
                  onTap: _startSearch,
                ),
                // 3. Share
                ReaderBottomRowItem(
                  icon: AppIcons.share,
                  label: l10n.readerActionShare,
                  tooltip: l10n.readerActionShare,
                  onTap: () {
                    ref
                        .read(fileActionsControllerProvider)
                        .shareFiles([currentFile]);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(
    DocViewTokens tokens,
    dynamic l10n,
    bool isDark,
    double topInset,
    DocFile currentFile,
    List<String> outline,
    String ext,
  ) {
    final subtitle = _controller.info != null
        ? l10n.viewerOfficeUnitsSubtitle(
            _controller.info!.unitCount,
            ext.toUpperCase(),
          )
        : FormatUtils.formatFileSize(widget.file.sizeBytes, context.l10n.localeName);

    return Container(
      padding: EdgeInsets.fromLTRB(8, topInset + 4, 8, 8),
      decoration: BoxDecoration(
        color: (isDark ? DocViewColors.backgroundDark : Colors.white)
            .withValues(alpha: 0.96),
        border: Border(
          bottom: BorderSide(
            color: tokens.hairline.withValues(alpha: 0.6),
            width: 0.5,
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              AppIcons.back,
              color: tokens.textPrimary,
            ),
            tooltip: l10n.tooltipBack,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentFile.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DocViewTypography.titleMd.copyWith(
                    color: tokens.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DocViewTypography.captionXs.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Bookmark toggle
          IconButton(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            icon: Icon(
              currentFile.isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: currentFile.isBookmarked
                  ? tokens.primaryBlue
                  : tokens.textPrimary,
            ),
            tooltip: currentFile.isBookmarked
                ? l10n.tooltipRemoveBookmark
                : l10n.tooltipAddBookmark,
            onPressed: () {
              ref
                  .read(fileActionsControllerProvider)
                  .toggleBookmark(currentFile);
            },
          ),
          // 3-dot popup menu
          IconButton(
            key: const Key('office_top_menu_button'),
            icon: Icon(AppIcons.moreVert, color: tokens.textPrimary),
            tooltip: l10n.tooltipMoreActions,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () {
              ViewerMoreSheet.show(
                context,
                file: currentFile,
                hasOutline: outline.isNotEmpty,
                onOutline: outline.isNotEmpty
                    ? () => _showOutlineBottomSheet(context, outline)
                    : null,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    DocumentFailure failure,
    DocViewTokens tokens,
    dynamic l10n,
  ) {
    final (String title, String subtitle, IconData icon) = switch (failure) {
      EncryptedDocumentFailure() => (
          l10n.viewerErrorEncryptedTitle as String,
          l10n.viewerErrorEncryptedMessage as String,
          Icons.lock_outline_rounded,
        ),
      TooLargeFailure() => (
          l10n.viewerErrorTooLargeTitle as String,
          l10n.viewerErrorTooLargeMessage as String,
          Icons.data_usage_rounded,
        ),
      UnsupportedFormatFailure() => (
          l10n.viewerErrorUnsupportedFormatTitle as String,
          l10n.viewerErrorUnsupportedFormatMessage as String,
          Icons.help_outline_rounded,
        ),
      _ => (
          l10n.viewerErrorCantOpenTitle as String,
          l10n.viewerErrorCantOpenMessage as String,
          Icons.error_outline_rounded,
        ),
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: DocViewColors.pdfSolid.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 36,
                color: DocViewColors.pdfSolid,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: DocViewTypography.headlineSm.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: DocViewTypography.bodyMd.copyWith(
                color: tokens.textSecondary,
              ),
            ),
            const SizedBox(height: 28),
            DocPrimaryButton(
              label: l10n.viewerActionOpenExternal,
              icon: const Icon(
                Icons.open_in_new_rounded,
                size: 20,
                color: Colors.white,
              ),
              onPressed: () {
                ExternalActivityGuard.leave(() => OpenFilex.open(widget.file.path));
              },
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(
                l10n.viewerErrorBackToFiles,
                style: DocViewTypography.labelLg.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
