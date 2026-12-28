import 'package:flutter/material.dart';

/// One plain colour for the icon of each tool. All are dark enough for a white
/// symbol on top.
abstract final class ToolColors {
  static const Color imageToPdf = Color(0xFFE02B2B);
  static const Color scanToPdf = Color(0xFF00838F);
  static const Color createPdf = Color(0xFFD9500B);
  static const Color pdfToWord = Color(0xFF1E5FD8);
  static const Color pdfToImage = Color(0xFFD6246E);
  static const Color pdfToText = Color(0xFF475569);
  static const Color textToPdf = Color(0xFF0277BD);
  static const Color csvToPdf = Color(0xFF0B7F5A);
  static const Color addText = Color(0xFF7C3AED);
  static const Color sign = Color(0xFF0F766E);
  static const Color managePages = Color(0xFF4F46E5);
  static const Color mergePdf = Color(0xFF1A66E8);
  static const Color splitPdf = Color(0xFF1B8A45);
  static const Color importFiles = Color(0xFF0284C7);
  static const Color recycleBin = Color(0xFF64748B);
  static const Color printPdf = Color(0xFF334155);
  static const Color bookmark = Color(0xFFC77700);
}
