import 'dart:typed_data';

import 'package:pdf/pdf.dart';

/// Whether a noticeable part of [text] (5% or more) has no letters in the font.
///
/// Such a PDF would show empty boxes, so the converters stop with a clear
/// message. A few unknown symbols, such as one emoji, are allowed.
bool fontMissesText(Uint8List fontBytes, String text) {
  final glyphs = TtfParser(ByteData.sublistView(fontBytes)).charToGlyphIndexMap;
  var total = 0;
  var missing = 0;
  for (final rune in text.runes) {
    if (rune <= 0x20) continue;
    total++;
    if (!glyphs.containsKey(rune)) missing++;
  }
  return missing > 0 && missing * 20 >= total;
}
