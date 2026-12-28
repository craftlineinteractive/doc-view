import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import 'package:pdfrx/pdfrx.dart';

import '../../../core/constants/file_types.dart';
import '../../../core/utils/page_range_parser.dart';
import '../../models/doc_file.dart';
import '../pdf/pdf_output_service.dart';

/// Output image format for PDF to Image conversion.
enum PdfImageFormat {
  png('png'),
  jpg('jpg');

  const PdfImageFormat(this.extension);
  final String extension;
}

/// Reasons for PDF to Image conversion failure.
enum PdfToImageErrorReason {
  fileNotFound,
  encrypted,
  invalidPageRange,
  renderFailed,
}

/// Typed exception thrown during PDF to Image export.
class PdfToImageException implements Exception {
  const PdfToImageException(this.reason, [this.message]);

  final PdfToImageErrorReason reason;
  final String? message;

  @override
  String toString() => 'PdfToImageException($reason, ${message ?? ""})';
}

Future<Uint8List> _encodeJpgFromPngBytes(Uint8List pngBytes) async {
  try {
    return await FlutterImageCompress.compressWithList(
      pngBytes,
      format: CompressFormat.jpeg,
      quality: 92,
    );
  } catch (e) {
    // Never save PNG data under a .jpg name.
    throw PdfToImageException(PdfToImageErrorReason.renderFailed, e.toString());
  }
}

/// Service rendering PDF pages to PNG/JPG images and registering them via [PdfOutputService].
class PdfToImageService {
  PdfToImageService({required this.outputService});

  final PdfOutputService outputService;

  static const int maxPagesPerExport = 500;

  /// Converts selected or all pages of [sourcePath] into image files.
  ///
  /// Returns the list of registered [DocFile] outputs.
  Future<List<DocFile>> convertPdfToImages({
    required String sourcePath,
    required String baseName,
    PdfImageFormat format = PdfImageFormat.png,
    String? pageRangeInput,
    String? password,
    double scale = 2.0,
    void Function(int done, int total)? onProgress,
    bool Function()? isCancelled,
  }) async {
    final sourceFile = File(sourcePath);
    if (!await sourceFile.exists()) {
      throw const PdfToImageException(PdfToImageErrorReason.fileNotFound);
    }

    PdfDocument? doc;
    try {
      doc = await PdfDocument.openFile(
        sourcePath,
        passwordProvider: password != null ? () => password : null,
      );
    } catch (e) {
      final lower = e.toString().toLowerCase();
      if (lower.contains('password') || lower.contains('encrypt')) {
        throw const PdfToImageException(PdfToImageErrorReason.encrypted);
      }
      throw PdfToImageException(PdfToImageErrorReason.renderFailed, e.toString());
    }

    try {
      final totalPages = doc.pages.length;
      if (totalPages == 0) {
        throw const PdfToImageException(PdfToImageErrorReason.renderFailed, 'Empty document');
      }

      final pageIndices = <int>[];
      final trimmedRange = pageRangeInput?.trim() ?? '';
      if (trimmedRange.isEmpty) {
        for (var i = 0; i < totalPages && i < maxPagesPerExport; i++) {
          pageIndices.add(i);
        }
      } else {
        try {
          final ranges = parsePageRanges(trimmedRange, totalPages);
          for (final r in ranges) {
            for (var pNum = r.start; pNum <= r.end; pNum++) {
              if (!pageIndices.contains(pNum - 1)) {
                pageIndices.add(pNum - 1);
              }
              if (pageIndices.length >= maxPagesPerExport) break;
            }
            if (pageIndices.length >= maxPagesPerExport) break;
          }
        } catch (e) {
          throw PdfToImageException(PdfToImageErrorReason.invalidPageRange, e.toString());
        }
      }

      if (pageIndices.isEmpty) {
        throw const PdfToImageException(PdfToImageErrorReason.invalidPageRange);
      }

      final outputDir = await outputService.getOutputDir();
      final cleanBase = PdfOutputService.sanitizeFileName(baseName);
      final outputs = <DocFile>[];
      final total = pageIndices.length;

      for (var step = 0; step < total; step++) {
        if (isCancelled?.call() ?? false) {
          break;
        }

        final pageIndex = pageIndices[step];
        final page = doc.pages[pageIndex];

        // Cap rendered bitmap dimensions safely at 2200px to keep memory low
        final rawWidth = (page.width * scale).round().clamp(200, 2200);
        final rawHeight = ((rawWidth / page.width) * page.height).round().clamp(200, 3200);

        final pdfImage = await page.render(
          width: rawWidth,
          height: rawHeight,
        );
        if (pdfImage == null) continue;

        Uint8List outBytes;
        try {
          final uiImage = await pdfImage.createImage();
          try {
            final byteData =
                await uiImage.toByteData(format: ui.ImageByteFormat.png);
            if (byteData == null) continue;
            final pngBytes = byteData.buffer.asUint8List();
            if (format == PdfImageFormat.jpg) {
              outBytes = await _encodeJpgFromPngBytes(pngBytes);
            } else {
              outBytes = pngBytes;
            }
          } finally {
            uiImage.dispose();
          }
        } finally {
          pdfImage.dispose();
        }

        final targetFile = PdfOutputService.uniqueFileWithExtensionInDir(
          outputDir,
          '${cleanBase}_p${pageIndex + 1}',
          format.extension,
        );
        await targetFile.writeAsBytes(outBytes, flush: true);

        final registered = await outputService.registerConvertedFile(
          targetFile,
          extension: p.extension(targetFile.path).replaceFirst('.', ''),
          category: FileCategory.image,
        );
        outputs.add(registered);
        onProgress?.call(step + 1, total);
      }

      if (outputs.isEmpty && !(isCancelled?.call() ?? false)) {
        throw const PdfToImageException(PdfToImageErrorReason.renderFailed);
      }

      return outputs;
    } finally {
      await doc.dispose();
    }
  }
}
