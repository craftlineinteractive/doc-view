import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:open_filex/open_filex.dart';

import '../../core/utils/external_activity_guard.dart';
import '../../core/constants/file_types.dart';
import '../../core/extensions/l10n_extension.dart';
import '../../data/models/doc_file.dart';
import '../../shared/widgets/reader/reader_loading.dart';
import '../providers/providers.dart';
import 'edit/edit_flow.dart';
import 'image_viewer_screen.dart';
import 'office_viewer_screen.dart';
import 'pdf_viewer_screen.dart';
import 'spreadsheet_viewer_screen.dart';
import 'txt_viewer_screen.dart';

/// Central dispatcher for the `/viewer` route.
///
/// Verifies file existence on disk, deletes missing files from the database with a notification,
/// routes supported formats (PDF, Image, TXT, and Office formats) to dedicated viewers, and
/// delegates unsupported formats (ODT, ODS, ODP, Other) to external system apps via [OpenFilex].
class ViewerScreen extends ConsumerStatefulWidget {
  const ViewerScreen({
    required this.file,
    super.key,
  });

  final DocFile file;

  @override
  ConsumerState<ViewerScreen> createState() => _ViewerScreenState();
}

class _ViewerScreenState extends ConsumerState<ViewerScreen> {
  bool _isChecking = true;

  /// Back then belongs to the editor.
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _verifyAndRoute());
  }

  Future<void> _verifyAndRoute() async {
    final fileOnDisk = File(widget.file.path);
    final exists = await fileOnDisk.exists();

    if (!exists) {
      if (widget.file.id != null) {
        await ref
            .read(fileActionsControllerProvider)
            .deleteFile(widget.file.id!);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.viewerDispatcherFileMissing)),
        );
        Navigator.of(context).pop();
      }
      return;
    }

    // Supported formats in-app: PDF, Image, TXT, and supported Office extensions
    final isSupportedInApp = widget.file.category == FileCategory.pdf ||
        widget.file.category == FileCategory.image ||
        widget.file.category == FileCategory.txt ||
        isOfficeViewerSupported(widget.file.path);

    if (!isSupportedInApp) {
      final result = await ExternalActivityGuard.leave(() => OpenFilex.open(widget.file.path));
      if (mounted) {
        Navigator.of(context).pop();
        if (result.type != ResultType.done) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.viewerErrorNoAppFound)),
          );
        }
      }
      return;
    }

    if (mounted) {
      setState(() {
        _isChecking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Widget content;
    if (_isChecking) {
      content = Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: const ReaderLoading(),
      );
    } else {
      final lastDot = widget.file.path.lastIndexOf('.');
      final ext = (lastDot != -1 && lastDot < widget.file.path.length - 1)
          ? widget.file.path.substring(lastDot + 1).toLowerCase()
          : '';
      content = _buildContent(context, ext);
    }

    return PopScope(
      canPop: Navigator.of(context).canPop(),
      onPopInvokedWithResult: (didPop, result) {
        if (didPop || _isEditing) return;
        // Without a page to go back to, as for a file from another app.
        if (context.mounted && !Navigator.of(context).canPop()) {
          context.go('/home');
        }
      },
      child: NotificationListener<EditModeNotification>(
        onNotification: (notification) {
          _isEditing = notification.isEditing;
          return true;
        },
        child: content,
      ),
    );
  }

  Widget _buildContent(BuildContext context, String ext) {
    // Route native spreadsheet grid viewer for modern XLSX, XLSM, CSV, and TSV
    if (ext == 'xlsx' || ext == 'xlsm' || ext == 'csv' || ext == 'tsv') {
      return SpreadsheetViewerScreen(file: widget.file);
    }

    if (isOfficeViewerSupported(widget.file.path)) {
      return OfficeViewerScreen(file: widget.file);
    }

    switch (widget.file.category) {
      case FileCategory.pdf:
        return PdfViewerScreen(file: widget.file);
      case FileCategory.image:
        return ImageViewerScreen(file: widget.file);
      case FileCategory.txt:
        return TxtViewerScreen(file: widget.file);
      case FileCategory.word:
      case FileCategory.excel:
      case FileCategory.ppt:
      case FileCategory.other:
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: const SizedBox.shrink(),
        );
    }
  }
}
