import 'dart:async';
import 'dart:io';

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
import '../../../shared/widgets/ads/ad_placeholders.dart';
import '../../../shared/widgets/modals/doc_modals.dart';
import '../../../shared/widgets/modals/monthly_limit_sheet.dart';
import '../../../data/services/convert/csv_to_pdf_service.dart';
import '../../providers/providers.dart';
import '../widgets/tool_error_sheet.dart';
import '../widgets/tool_file_picker_screen.dart';
import '../widgets/tool_result_sheet.dart';
import 'widgets/convert_shared_widgets.dart';

/// Screen converting `.csv` and `.tsv` tabular files into formatted PDF tables.
class CsvToPdfScreen extends ConsumerStatefulWidget {
  const CsvToPdfScreen({this.initialFile, super.key});

  final DocFile? initialFile;

  @override
  ConsumerState<CsvToPdfScreen> createState() => _CsvToPdfScreenState();
}

class _CsvToPdfScreenState extends ConsumerState<CsvToPdfScreen> {
  DocFile? _selectedFile;
  bool _landscape = true;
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

  Future<void> _pickCsvFile() async {
    final picked = await ToolFilePickerScreen.pickSingle(
      context,
      title: context.l10n.toolCsvToPdf,
      category: FileCategory.excel,
      allowedExtensions: const ['csv', 'tsv'],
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
        subDir: 'csv_to_pdf_inputs',
      );
      final outputService = ref.read(pdfOutputServiceProvider);
      final targetFile = await outputService.uniqueFile(rawName);

      await ref.read(csvToPdfServiceProvider).convertCsvToPdf(
            sourcePath: cached.path,
            outputPath: targetFile.path,
            title: rawName,
            landscape: _landscape,
          );

      final docFile = await outputService.registerOutput(File(targetFile.path));
      await ToolQuotaGuard.recordSuccessUse(ref);
      unawaited(ref.read(adServiceProvider).preloadInterstitialAfterSuccess());

      if (mounted && Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
      if (!mounted) return;
      setState(() => _isConverting = false);

      await ToolResultSheet.show(
        context,
        files: [docFile],
        onDone: () async {
          if (mounted) {
            await InterstitialPlaceholder.show(context, ref: ref);
            if (mounted) Navigator.of(context).pop();
          }
        },
      );
    } catch (e, st) {
      AppLog.e('Convert', 'csv_to_pdf_failed', e, st);
      if (mounted && Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
      if (!mounted) return;
      setState(() => _isConverting = false);

      await ToolErrorSheet.show(
        context,
        title: l10n.toolCsvToPdf,
        errorMessage: switch (e) {
          CsvToPdfException(reason: CsvToPdfErrorReason.unsupportedLetters) =>
            l10n.convertErrorUnsupportedLetters,
          _ => l10n.convertErrorFailed(e.toString()),
        },
        errorCode: 'CSV_TO_PDF_FAILED',
        onRetry: _convert,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ConvertScaffoldShell(
      title: l10n.toolCsvToPdf,
      actionLabel: l10n.convertActionConvert,
      canConvert: _selectedFile != null && !_isConverting,
      onConvert: _convert,
      children: [
        ConvertSourceFileCard(
          file: _selectedFile,
          emptyLabel: l10n.convertSelectCsvFile,
          category: FileCategory.excel,
          onPick: _pickCsvFile,
        ),
        const SizedBox(height: 16),
        ConvertOptionChipGroup<bool>(
          label: l10n.convertOrientationLabel,
          options: const [true, false],
          selected: _landscape,
          labelBuilder: (isLandscape) => isLandscape
              ? l10n.convertOrientationLandscape
              : l10n.convertOrientationPortrait,
          onSelected: (v) => setState(() => _landscape = v),
        ),
        const SizedBox(height: 16),
        ConvertFileNameField(
          controller: _nameController,
          suffixExt: '.pdf',
        ),
      ],
    );
  }
}
