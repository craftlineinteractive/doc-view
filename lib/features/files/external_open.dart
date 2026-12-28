import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/doc_view_tokens.dart';
import '../../core/theme/doc_view_typography.dart';
import '../../data/models/doc_file.dart';
import '../providers/providers.dart';

/// Imports documents that another app handed over with "Open with" or "Share".
class ExternalDocumentImporter {
  ExternalDocumentImporter(this._ref);

  final Ref _ref;
  final Map<String, Future<DocFile>> _imports = {};

  /// Imports the copy at [path]. The splash screen and the app both ask for the
  /// document that started the app, so each path is imported once.
  Future<DocFile> import(String path) => _imports[path] ??= _import(path);

  Future<DocFile> _import(String path) async {
    if (path.isEmpty) {
      throw const FileSystemException('The other app did not share the file');
    }
    final importService = _ref.read(importServiceProvider);
    final file = await importService.importFromPath(path);
    for (final extra
        in await _ref.read(openWithServiceProvider).takeExtraFiles()) {
      await importService.importFromPath(extra);
    }
    _ref.invalidate(categoryCountsProvider);
    _ref.invalidate(filesProvider);
    return file;
  }
}

final externalDocumentImporterProvider =
    Provider<ExternalDocumentImporter>(ExternalDocumentImporter.new);

/// Shown the moment another app sends a document. It is replaced by the viewer
/// when the document is ready, so the user never waits on the Home page.
class ExternalOpenScreen extends ConsumerStatefulWidget {
  const ExternalOpenScreen({required this.document, super.key});

  final Future<DocFile> document;

  @override
  ConsumerState<ExternalOpenScreen> createState() => _ExternalOpenScreenState();
}

class _ExternalOpenScreenState extends ConsumerState<ExternalOpenScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _open());
  }

  Future<void> _open() async {
    try {
      final file = await widget.document;
      if (!mounted) return;
      ref.read(fileActionsControllerProvider).markOpened(file);
      context.pushReplacement('/viewer', extra: file);
    } catch (_) {
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      final message = context.l10n.openWithFailed;
      context.pop();
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 140,
              height: 3,
              child: LinearProgressIndicator(
                backgroundColor: tokens.hairline,
                valueColor: AlwaysStoppedAnimation<Color>(tokens.primaryBlue),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.viewerOpeningDocument,
              style: DocViewTypography.bodyMd.copyWith(
                color: tokens.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
