import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';

import '../../models/document_edit.dart';

/// The parts of a Word, Excel or PowerPoint file. Parts that are not written
/// keep their bytes and their place.
class OoxmlPackage {
  /// Throws [EditRefused] for a file with a password and for a damaged file.
  OoxmlPackage(Uint8List bytes) : _archive = _open(bytes);

  Archive _archive;

  static Archive _open(Uint8List bytes) {
    if (isEncrypted(bytes)) throw const EditRefused(EditRefusal.protected);
    try {
      final archive = ZipDecoder().decodeBytes(bytes);
      if (archive.files.isNotEmpty) return archive;
    } catch (_) {
      // Handled below.
    }
    throw const EditRefused(EditRefusal.damaged);
  }

  /// Office wraps a file with a password in the container of the old formats.
  static bool isEncrypted(List<int> bytes) {
    const mark = [0xD0, 0xCF, 0x11, 0xE0, 0xA1, 0xB1, 0x1A, 0xE1];
    return bytes.length >= mark.length &&
        Iterable<int>.generate(mark.length).every((i) => bytes[i] == mark[i]);
  }

  /// True when the file has a digital signature.
  bool get isSigned =>
      _archive.files.any((file) => file.name.startsWith('_xmlsignatures/'));

  Iterable<String> get names => _archive.files.map((file) => file.name);

  /// The check number of a part, which changes with its bytes.
  int? checksum(String path) => _archive.findFile(path)?.crc32;

  /// The text of a part, or null when it does not exist.
  String? read(String path) {
    final file = _archive.findFile(path);
    if (file == null) return null;
    try {
      return utf8.decode(file.content as List<int>);
    } catch (_) {
      throw EditRefused(EditRefusal.damaged, path);
    }
  }

  void write(String path, String xml) {
    final data = utf8.encode(xml);
    final file = ArchiveFile(path, data.length, data);
    final old = _archive.findFile(path);
    if (old != null) {
      file
        ..lastModTime = old.lastModTime
        ..mode = old.mode;
    }
    // Takes the place of the old part.
    _archive.addFile(file);
  }

  void remove(String path) {
    final kept = Archive();
    _archive.files.where((file) => file.name != path).forEach(kept.addFile);
    _archive = kept;
  }

  Uint8List encode() => Uint8List.fromList(ZipEncoder().encode(_archive)!);
}

/// The part that a relationship in [source] points at.
String resolveTarget(String source, String target) {
  if (target.startsWith('/')) return target.substring(1);
  final path = source.split('/')..removeLast();
  for (final step in target.split('/')) {
    if (step == '..') {
      if (path.isNotEmpty) path.removeLast();
    } else if (step != '.') {
      path.add(step);
    }
  }
  return path.join('/');
}

/// "xl/workbook.xml" has its relationships in "xl/_rels/workbook.xml.rels".
String relationshipsOf(String path) {
  final slash = path.lastIndexOf('/') + 1;
  return '${path.substring(0, slash)}_rels/${path.substring(slash)}.rels';
}

/// The value of an attribute in the start tag [tag].
String? attributeOf(String tag, String name) {
  final match = RegExp('\\s${RegExp.escape(name)}\\s*=\\s*(?:"([^"]*)"|\'([^\']*)\')')
      .firstMatch(tag);
  final value = match?[1] ?? match?[2];
  return value == null ? null : unescapeXml(value);
}

String unescapeXml(String text) => text.contains('&')
    ? text.replaceAllMapped(
        RegExp('&(#x[0-9a-fA-F]+|#[0-9]+|lt|gt|quot|apos|amp);'),
        (match) => switch (match[1]!) {
          'lt' => '<',
          'gt' => '>',
          'quot' => '"',
          'apos' => "'",
          'amp' => '&',
          final code => String.fromCharCode(
              code[1] == 'x'
                  ? int.parse(code.substring(2), radix: 16)
                  : int.parse(code.substring(1)),
            ),
        },
      )
    : text;

/// Text for between two tags, without the characters that XML does not allow.
String escapeXml(String text) => cleanXmlText(text)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;');

/// Drops control characters and halves of characters.
String cleanXmlText(String text) => text
    .replaceAll('\r\n', '\n')
    .replaceAll('\r', '\n')
    .replaceAll(_notAllowed, '');

final _notAllowed = RegExp(
  '[\u0000-\u0008\u000B\u000C\u000E-\u001F\uFFFE\uFFFF]'
  '|[\uD800-\uDBFF](?![\uDC00-\uDFFF])|(?<![\uD800-\uDBFF])[\uDC00-\uDFFF]',
);
