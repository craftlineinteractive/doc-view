import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;

import '../../../core/constants/file_types.dart';
import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/utils/app_log.dart';
import '../../../core/utils/file_ingest_helper.dart';
import '../../../core/utils/format_utils.dart';
import '../../../data/models/doc_file.dart';
import '../../../data/services/ads/ad_service.dart';
import '../../../data/services/convert/pdf_to_text_service.dart';
import '../../../shared/widgets/ads/ad_placeholders.dart';
import '../../../shared/widgets/modals/doc_modals.dart';
import '../../../shared/widgets/modals/monthly_limit_sheet.dart';
import '../../providers/providers.dart';
import '../widgets/tool_error_sheet.dart';
import '../widgets/tool_file_picker_screen.dart';
import 'widgets/convert_shared_widgets.dart';

/// Screen extracting PDF text into a UTF-8 `.txt` document.
class PdfToTextScreen extends ConsumerStatefulWidget {
  const PdfToTextScreen({this.initialFile, super.key});

  final DocFile? initialFile;

  @override
  ConsumerState<PdfToTextScreen> createState() => _PdfToTextScreenState();
}

class _PdfToTextScreenState extends ConsumerState<PdfToTextScreen> {
  DocFile? _selectedFile;
  bool _includePageHeaders = true;
  bool _isConverting = false;
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _selectedFile = widget.initialFile;
    _nameController = TextEditingController(
      text: widget.initialFile != null
          ? p.basenameWithoutExtension(widget.initialFile!.name)
          : '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickPdf() async {
    final picked = await ToolFilePickerScreen.pickSingle(
      context,
      title: context.l10n.toolPdfToText,
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedFile = picked;
        _nameController.text = p.basenameWithoutExtension(picked.name);
      });
    }
  }

  Future<void> _convert() async {
    final file = _selectedFile;
    if (file == null || _isConverting) return;

    final allowed = await ToolQuotaGuard.checkOrShowLimit(context, ref);
    if (!allowed || !mounted) return;

    final l10n = context.l10n;
    final rawName = _nameController.text.trim().isEmpty
        ? p.basenameWithoutExtension(file.name)
        : _nameController.text.trim();

    setState(() => _isConverting = true);

    showModalBottomSheet<void>(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: ctx.tokens.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: ProgressSheet(
          title: l10n.convertConvertingTitle,
          statusText: file.name,
          progress: 0.0,
        ),
      ),
    );

    try {
      final cached = await FileIngestHelper.ingestToCache(
        file.path,
        subDir: 'pdf_to_text_inputs',
      );
      final outputService = ref.read(pdfOutputServiceProvider);
      final targetFile = await outputService.uniqueFileWithExtension(rawName, 'txt');

      await ref.read(pdfToTextServiceProvider).convertPdfToText(
            sourcePath: cached.path,
            outputPath: targetFile.path,
            includePageHeaders: _includePageHeaders,
          );

      final convertedDoc = await outputService.registerConvertedFile(
        File(targetFile.path),
        extension: 'txt',
        category: FileCategory.txt,
      );

      await ToolQuotaGuard.recordSuccessUse(ref);
      unawaited(ref.read(adServiceProvider).preloadInterstitialAfterSuccess());

      if (mounted && Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
      if (!mounted) return;
      setState(() => _isConverting = false);

      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (ctx) => Container(
          decoration: BoxDecoration(
            color: ctx.tokens.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SafeArea(
            child: ResultSheet(
              title: l10n.convertSuccessTitle,
              fileName: convertedDoc.name,
              metadata: FormatUtils.formatFileSize(convertedDoc.sizeBytes, context.l10n.localeName),
              onOpen: () {
                Navigator.of(ctx).pop();
                context.push('/viewer', extra: convertedDoc);
              },
              onShare: () {
                ref.read(fileOperationsServiceProvider).share([convertedDoc]);
              },
              onClose: () async {
                Navigator.of(ctx).pop();
                if (mounted) {
                  await InterstitialPlaceholder.show(context, ref: ref);
                }
              },
            ),
          ),
        ),
      );
    } catch (e, st) {
      AppLog.e('Convert', 'pdf_to_text_failed', e, st);
      if (mounted && Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
      if (!mounted) return;
      setState(() => _isConverting = false);

      final String msg;
      final String code;
      if (e is PdfToTextException && e.reason == PdfToTextErrorReason.noTextFound) {
        msg = l10n.convertErrorNoText;
        code = 'NO_TEXT_FOUND';
      } else if (e is PdfToTextException && e.reason == PdfToTextErrorReason.encrypted) {
        msg = l10n.annotateErrorPasswordProtected;
        code = 'PDF_ENCRYPTED';
      } else {
        msg = l10n.convertErrorFailed(e.toString());
        code = 'PDF_TO_TEXT_FAILED';
      }

      await ToolErrorSheet.show(
        context,
        title: l10n.toolPdfToText,
        errorMessage: msg,
        errorCode: code,
        onRetry: _convert,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tokens = context.tokens;

    return ConvertScaffoldShell(
      title: l10n.toolPdfToText,
      actionLabel: l10n.convertActionConvert,
      canConvert: _selectedFile != null && !_isConverting,
      onConvert: _convert,
      children: [
        ConvertSourceFileCard(
          file: _selectedFile,
          emptyLabel: l10n.convertSelectPdf,
          category: FileCategory.pdf,
          onPick: _pickPdf,
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: tokens.surfaceAlt,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: tokens.hairline),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: SwitchListTile(
              key: const Key('pdf_to_text_headers_switch'),
              title: Text(l10n.convertIncludePageHeaders),
              subtitle: Text(l10n.convertIncludePageHeadersSub),
              value: _includePageHeaders,
              onChanged: (v) => setState(() => _includePageHeaders = v),
            ),
          ),
        ),
        const SizedBox(height: 16),
        ConvertFileNameField(
          controller: _nameController,
          suffixExt: '.txt',
        ),
      ],
    );
  }
}
