import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../core/constants/file_types.dart';
import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../../core/utils/app_log.dart';
import '../../../core/utils/file_ingest_helper.dart';
import '../../../data/models/doc_file.dart';
import '../../../data/services/ads/ad_service.dart';
import '../../../data/services/convert/text_to_pdf_service.dart';
import '../../../shared/widgets/ads/ad_placeholders.dart';
import '../../../shared/widgets/modals/doc_modals.dart';
import '../../../shared/widgets/modals/monthly_limit_sheet.dart';
import '../../providers/providers.dart';
import '../widgets/tool_error_sheet.dart';
import '../widgets/tool_file_picker_screen.dart';
import '../widgets/tool_result_sheet.dart';
import 'widgets/convert_shared_widgets.dart';

/// Screen converting `.txt`/`.md`/`.log` files or entered plain text into a formatted PDF.
class TextToPdfScreen extends ConsumerStatefulWidget {
  const TextToPdfScreen({this.initialFile, super.key});

  final DocFile? initialFile;

  @override
  ConsumerState<TextToPdfScreen> createState() => _TextToPdfScreenState();
}

class _TextToPdfScreenState extends ConsumerState<TextToPdfScreen> {
  DocFile? _selectedFile;
  ConvertFontSize _fontSize = ConvertFontSize.medium;
  ConvertPageSize _pageSize = ConvertPageSize.a4;
  bool _isConverting = false;

  late final TextEditingController _nameController;
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _selectedFile = widget.initialFile;
    _nameController = TextEditingController(
      text: widget.initialFile != null
          ? p.basenameWithoutExtension(widget.initialFile!.name)
          : 'Notes',
    );
    _textController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _textController.dispose();
    super.dispose();
  }

  Future<void> _pickTextFile() async {
    final picked = await ToolFilePickerScreen.pickSingle(
      context,
      title: context.l10n.toolTextToPdf,
      category: FileCategory.txt,
      allowedExtensions: const ['txt', 'md', 'log'],
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedFile = picked;
        _nameController.text = p.basenameWithoutExtension(picked.name);
      });
    }
  }

  Future<void> _convert() async {
    if (_isConverting) return;

    final l10n = context.l10n;
    final hasFile = _selectedFile != null;
    final hasTypedText = _textController.text.trim().isNotEmpty;
    if (!hasFile && !hasTypedText) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.convertErrorEmptyInput)),
      );
      return;
    }

    final allowed = await ToolQuotaGuard.checkOrShowLimit(context, ref);
    if (!allowed || !mounted) return;

    final rawName = _nameController.text.trim().isEmpty
        ? 'Notes'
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
          statusText: rawName,
          progress: 0.0,
        ),
      ),
    );

    try {
      final outputService = ref.read(pdfOutputServiceProvider);
      final targetFile = await outputService.uniqueFile(rawName);
      final service = ref.read(textToPdfServiceProvider);

      if (hasFile) {
        final cached = await FileIngestHelper.ingestToCache(
          _selectedFile!.path,
          subDir: 'text_to_pdf_inputs',
        );
        await service.convertFileToPdf(
          sourcePath: cached.path,
          outputPath: targetFile.path,
          title: rawName,
          fontSize: _fontSize,
          pageSize: _pageSize,
        );
      } else {
        await service.convertStringToPdf(
          text: _textController.text,
          outputPath: targetFile.path,
          title: rawName,
          fontSize: _fontSize,
          pageSize: _pageSize,
        );
      }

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
      AppLog.e('Convert', 'text_to_pdf_failed', e, st);
      if (mounted && Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
      if (!mounted) return;
      setState(() => _isConverting = false);

      final msg = switch (e) {
        TextToPdfException(reason: TextToPdfErrorReason.emptyContent) =>
          l10n.convertErrorEmptyInput,
        TextToPdfException(reason: TextToPdfErrorReason.unsupportedLetters) =>
          l10n.convertErrorUnsupportedLetters,
        _ => l10n.convertErrorFailed(e.toString()),
      };

      await ToolErrorSheet.show(
        context,
        title: l10n.toolTextToPdf,
        errorMessage: msg,
        errorCode: 'TEXT_TO_PDF_FAILED',
        onRetry: _convert,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tokens = context.tokens;
    final hasInput = _selectedFile != null || _textController.text.trim().isNotEmpty;

    return ConvertScaffoldShell(
      title: l10n.toolTextToPdf,
      actionLabel: l10n.convertActionConvert,
      canConvert: hasInput && !_isConverting,
      onConvert: _convert,
      children: [
        ConvertSourceFileCard(
          file: _selectedFile,
          emptyLabel: l10n.convertSelectTextFile,
          category: FileCategory.txt,
          onPick: _pickTextFile,
        ),
        const SizedBox(height: 16),
        Text(
          l10n.convertOrPasteText,
          style: DocViewTypography.labelMd.copyWith(
            color: tokens.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          key: const Key('text_to_pdf_input_field'),
          controller: _textController,
          maxLines: 6,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: l10n.convertPasteTextHint,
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
        ConvertOptionChipGroup<ConvertPageSize>(
          label: l10n.convertPageSizeLabel,
          options: ConvertPageSize.values,
          selected: _pageSize,
          labelBuilder: (s) => s == ConvertPageSize.a4 ? 'A4' : 'Letter',
          onSelected: (s) => setState(() => _pageSize = s),
        ),
        const SizedBox(height: 16),
        ConvertOptionChipGroup<ConvertFontSize>(
          label: l10n.convertFontSizeLabel,
          options: ConvertFontSize.values,
          selected: _fontSize,
          labelBuilder: (f) {
            switch (f) {
              case ConvertFontSize.small:
                return l10n.convertFontSmall;
              case ConvertFontSize.medium:
                return l10n.convertFontMedium;
              case ConvertFontSize.large:
                return l10n.convertFontLarge;
            }
          },
          onSelected: (f) => setState(() => _fontSize = f),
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
