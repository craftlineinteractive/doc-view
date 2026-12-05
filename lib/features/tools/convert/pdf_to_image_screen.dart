import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../core/constants/file_types.dart';
import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/utils/app_log.dart';
import '../../../core/utils/file_ingest_helper.dart';
import '../../../data/models/doc_file.dart';
import '../../../data/services/ads/ad_service.dart';
import '../../../data/services/convert/pdf_to_image_service.dart';
import '../../../shared/widgets/ads/ad_placeholders.dart';
import '../../../shared/widgets/modals/doc_modals.dart';
import '../../../shared/widgets/modals/monthly_limit_sheet.dart';
import '../../providers/providers.dart';
import '../widgets/tool_error_sheet.dart';
import '../widgets/tool_file_picker_screen.dart';
import '../widgets/tool_result_sheet.dart';
import 'widgets/convert_shared_widgets.dart';

/// Screen converting PDF pages into PNG or JPG images.
class PdfToImageScreen extends ConsumerStatefulWidget {
  const PdfToImageScreen({this.initialFile, super.key});

  final DocFile? initialFile;

  @override
  ConsumerState<PdfToImageScreen> createState() => _PdfToImageScreenState();
}

class _PdfToImageScreenState extends ConsumerState<PdfToImageScreen> {
  DocFile? _selectedFile;
  PdfImageFormat _format = PdfImageFormat.png;
  late final TextEditingController _nameController;
  late final TextEditingController _rangeController;
  bool _isConverting = false;

  @override
  void initState() {
    super.initState();
    _selectedFile = widget.initialFile;
    _nameController = TextEditingController(
      text: widget.initialFile != null
          ? p.basenameWithoutExtension(widget.initialFile!.name)
          : '',
    );
    _rangeController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _rangeController.dispose();
    super.dispose();
  }

  Future<void> _pickPdf() async {
    final picked = await ToolFilePickerScreen.pickSingle(
      context,
      title: context.l10n.toolPdfToImage,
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
    var progress = 0.0;
    var donePages = 0;
    var totalPages = 1;
    var cancelled = false;
    StateSetter? sheetSetState;

    showModalBottomSheet<void>(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          sheetSetState = setSheetState;
          return Container(
            decoration: BoxDecoration(
              color: ctx.tokens.surface,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: ProgressSheet(
              title: l10n.convertConvertingTitle,
              statusText: l10n.pdfToWordConvertingProgress(donePages, totalPages),
              progress: progress,
              onCancel: () {
                cancelled = true;
                Navigator.of(ctx).pop();
              },
            ),
          );
        },
      ),
    );

    try {
      final cached = await FileIngestHelper.ingestToCache(
        file.path,
        subDir: 'pdf_to_image_inputs',
      );
      final service = ref.read(pdfToImageServiceProvider);
      final outputs = await service.convertPdfToImages(
        sourcePath: cached.path,
        baseName: rawName,
        format: _format,
        pageRangeInput: _rangeController.text.trim(),
        onProgress: (done, total) {
          donePages = done;
          totalPages = total;
          progress = total > 0 ? done / total : 0;
          if (mounted) sheetSetState?.call(() {});
        },
        isCancelled: () => cancelled,
      );

      if (mounted && Navigator.of(context, rootNavigator: true).canPop() && !cancelled) {
        Navigator.of(context, rootNavigator: true).pop();
      }

      if (cancelled || outputs.isEmpty || !mounted) {
        if (mounted) setState(() => _isConverting = false);
        return;
      }

      await ToolQuotaGuard.recordSuccessUse(ref);
      unawaited(ref.read(adServiceProvider).preloadInterstitialAfterSuccess());

      if (!mounted) return;
      setState(() => _isConverting = false);

      await ToolResultSheet.show(
        context,
        files: outputs,
        onDone: () async {
          if (mounted) {
            await InterstitialPlaceholder.show(context, ref: ref);
            if (mounted) Navigator.of(context).pop();
          }
        },
      );
    } catch (e, st) {
      AppLog.e('Convert', 'pdf_to_image_failed', e, st);
      if (mounted && Navigator.of(context, rootNavigator: true).canPop() && !cancelled) {
        Navigator.of(context, rootNavigator: true).pop();
      }
      if (!mounted) return;
      setState(() => _isConverting = false);

      String msg;
      String code;
      if (e is PdfToImageException && e.reason == PdfToImageErrorReason.invalidPageRange) {
        msg = l10n.convertErrorInvalidRange;
        code = 'INVALID_PAGE_RANGE';
      } else if (e is PdfToImageException && e.reason == PdfToImageErrorReason.encrypted) {
        msg = l10n.annotateErrorPasswordProtected;
        code = 'PDF_ENCRYPTED';
      } else {
        msg = l10n.convertErrorFailed(e.toString());
        code = 'PDF_TO_IMAGE_FAILED';
      }

      await ToolErrorSheet.show(
        context,
        title: l10n.toolPdfToImage,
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
      title: l10n.toolPdfToImage,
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
        ConvertOptionChipGroup<PdfImageFormat>(
          label: l10n.convertOutputFormatLabel,
          options: PdfImageFormat.values,
          selected: _format,
          labelBuilder: (f) => f.extension.toUpperCase(),
          onSelected: (f) => setState(() => _format = f),
        ),
        const SizedBox(height: 16),
        TextField(
          key: const Key('pdf_to_image_range_field'),
          controller: _rangeController,
          decoration: InputDecoration(
            labelText: l10n.convertPageRangeLabel,
            hintText: l10n.convertPageRangeHint,
            filled: true,
            fillColor: tokens.surfaceAlt,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: tokens.hairline),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: tokens.hairline),
            ),
          ),
        ),
        const SizedBox(height: 16),
        ConvertFileNameField(
          controller: _nameController,
          suffixExt: '.${_format.extension}',
        ),
      ],
    );
  }
}
