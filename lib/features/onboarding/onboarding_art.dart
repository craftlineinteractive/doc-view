import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/doc_view_colors.dart';
import '../../core/theme/doc_view_typography.dart';
import '../../core/theme/tool_gradients.dart';

/// Illustration of one onboarding page, drawn on a 340 x 340 canvas.
class OnboardingArt extends StatelessWidget {
  const OnboardingArt({
    required this.page,
    required this.offset,
    required this.float,
    super.key,
  });

  final int page;

  /// How far this page is swiped away: 0 is centered, 1 is one page to the left.
  final double offset;

  /// Phase of the slow floating movement, from 0 to 2 pi.
  final double float;

  /// Moves [child] up and down, and lets nearer things pass faster on a swipe.
  Widget _floating({
    required double left,
    required double top,
    required Widget child,
    double phase = 0,
    double depth = 1,
    double angle = 0,
  }) {
    return Positioned(
      left: left,
      top: top,
      child: Transform.translate(
        offset: Offset(-offset * 60 * depth, math.sin(float + phase) * 5 * depth),
        child: Transform.rotate(angle: angle, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        width: 340,
        height: 340,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Stack(
            clipBehavior: Clip.none,
            children: switch (page) {
              0 => _library(),
              1 => _reader(),
              _ => _tools(context),
            },
          ),
        ),
      ),
    );
  }

  // --- Page 1: documents of every type gathered in one folder ---
  List<Widget> _library() => [
        _floating(
          left: 14,
          top: 62,
          angle: -0.26,
          phase: 0.4,
          child: const _Sheet(
            label: 'XLS',
            color: DocViewColors.excelSolid,
            body: _SheetTable(),
          ),
        ),
        _floating(
          left: 206,
          top: 62,
          angle: 0.26,
          phase: 2.2,
          child: const _Sheet(
            label: 'PPT',
            color: DocViewColors.pptSolid,
            body: _SheetChart(),
          ),
        ),
        _floating(
          left: 62,
          top: 24,
          angle: -0.1,
          phase: 1.2,
          depth: 1.3,
          child: const _Sheet(
            label: 'DOC',
            color: DocViewColors.wordSolid,
            body: _SheetLines(),
          ),
        ),
        _floating(
          left: 150,
          top: 12,
          angle: 0.09,
          phase: 3.1,
          depth: 1.5,
          child: const _Sheet(
            label: 'PDF',
            color: DocViewColors.pdfSolid,
            body: _SheetLines(withPicture: true),
          ),
        ),
        _floating(left: 40, top: 168, depth: 0.6, child: const _Folder()),
      ];

  // --- Page 2: a phone with an open document ---
  List<Widget> _reader() => [
        _floating(left: 92, top: 6, depth: 0.6, child: const _ReaderPhone()),
        _floating(
          left: 26,
          top: 70,
          phase: 1,
          depth: 1.5,
          child: const _GlassIcon(
            icon: AppIcons.bookmark,
            color: Color(0xFFFFB020),
          ),
        ),
        _floating(
          left: 246,
          top: 44,
          phase: 2.4,
          depth: 1.8,
          child: const _GlassIcon(
            icon: Icons.search_rounded,
            color: Color(0xFF6D3FE0),
          ),
        ),
        _floating(
          left: 258,
          top: 196,
          phase: 3.6,
          depth: 1.4,
          child: const _GlassIcon(
            icon: Icons.dark_mode_rounded,
            color: Color(0xFF3B1A8F),
          ),
        ),
        _floating(
          left: 14,
          top: 208,
          phase: 4.6,
          depth: 1.7,
          child: const _GlassIcon(
            icon: Icons.format_size_rounded,
            color: Color(0xFF1A66E8),
          ),
        ),
      ];

  // --- Page 3: the tools as app icons ---
  List<Widget> _tools(BuildContext context) {
    final l10n = context.l10n;
    final tools = [
      (l10n.toolScanToPdf, AppIcons.scanner, ToolGradients.scanToPdf),
      (l10n.toolImageToPdf, AppIcons.image, ToolGradients.imageToPdf),
      (l10n.toolSign, Icons.draw_outlined, ToolGradients.addText),
      (l10n.toolMergePdf, AppIcons.merge, ToolGradients.mergePdf),
      (l10n.toolPdfToWord, AppIcons.word, ToolGradients.managePages),
      (l10n.toolSplitPdf, AppIcons.split, ToolGradients.splitPdf),
    ];
    return [
      for (final (i, (label, icon, gradient)) in tools.indexed)
        _floating(
          left: 4 + (i % 3) * 112,
          // The middle column sits lower, which keeps the grid from looking stiff.
          top: 14 + (i ~/ 3) * 152 + (i % 3 == 1 ? 26 : 0),
          phase: i * 1.1,
          depth: 1 + (i % 3) * 0.25,
          child: _ToolIcon(label: label, icon: icon, gradient: gradient),
        ),
    ];
  }
}

const List<BoxShadow> _softShadow = [
  BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12)),
];

const Color _line = Color(0xFFE3E6EE);

Widget _bar(double width, {double height = 6, Color color = _line}) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(height / 2),
      ),
    );

class _Sheet extends StatelessWidget {
  const _Sheet({required this.label, required this.color, required this.body});

  final String label;
  final Color color;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 160,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: _softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              label,
              style: DocViewTypography.labelMd.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
          ),
          const SizedBox(height: 12),
          body,
        ],
      ),
    );
  }
}

class _SheetLines extends StatelessWidget {
  const _SheetLines({this.withPicture = false});

  final bool withPicture;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _bar(58, height: 8, color: const Color(0xFFC9CFDD)),
        const SizedBox(height: 8),
        if (withPicture) ...[
          Container(
            height: 38,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFE1E1), Color(0xFFFFC2C2)],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(height: 8),
        ],
        for (final width in [96.0, 82.0, 92.0, if (!withPicture) 64.0]) ...[
          _bar(width),
          const SizedBox(height: 6),
        ],
      ],
    );
  }
}

class _SheetTable extends StatelessWidget {
  const _SheetTable();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var row = 0; row < 5; row++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                for (var column = 0; column < 3; column++)
                  Expanded(
                    child: Container(
                      height: 13,
                      margin: const EdgeInsets.only(right: 4),
                      decoration: BoxDecoration(
                        color: row == 0 ? const Color(0xFFBFE6CD) : _line,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _SheetChart extends StatelessWidget {
  const _SheetChart();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 88,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0E7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final height in [24.0, 42.0, 32.0, 62.0])
            Container(
              width: 13,
              height: height,
              decoration: BoxDecoration(
                color: DocViewColors.pptSolid.withValues(alpha: height / 62),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
        ],
      ),
    );
  }
}

class _Folder extends StatelessWidget {
  const _Folder();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      height: 160,
      child: Stack(
        children: [
          Positioned.fill(
            top: 12,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFFFFFF), Color(0xFFD5E6FF)],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: _softShadow,
              ),
            ),
          ),
          Positioned(
            left: 26,
            top: 0,
            child: Container(
              width: 92,
              height: 30,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
              ),
            ),
          ),
          Positioned.fill(
            top: 12,
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset('assets/docview_icon.png', width: 72, height: 72),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReaderPhone extends StatelessWidget {
  const _ReaderPhone();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 158,
      height: 322,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: const Color(0xFF17132B),
        borderRadius: BorderRadius.circular(32),
        boxShadow: _softShadow,
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: _bar(44, height: 9, color: const Color(0xFF17132B))),
            const SizedBox(height: 18),
            _bar(92, height: 11, color: const Color(0xFF2A2540)),
            const SizedBox(height: 8),
            _bar(62, height: 7, color: const Color(0xFFB9B3CF)),
            const SizedBox(height: 14),
            Container(
              height: 74,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFC4B5FD), Color(0xFF8B5CF6)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(
                  Icons.landscape_rounded,
                  size: 40,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 14),
            _bar(116),
            const SizedBox(height: 8),
            // The highlighted line shows a search hit.
            Container(
              padding: const EdgeInsets.symmetric(vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE58A),
                borderRadius: BorderRadius.circular(5),
              ),
              child: _bar(96, color: const Color(0xFFD9A400)),
            ),
            const SizedBox(height: 8),
            for (final width in [108.0, 116.0, 74.0]) ...[
              _bar(width),
              const SizedBox(height: 8),
            ],
            const Spacer(),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: const LinearProgressIndicator(
                value: 0.62,
                minHeight: 6,
                backgroundColor: _line,
                valueColor: AlwaysStoppedAnimation(Color(0xFF6D3FE0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassIcon extends StatelessWidget {
  const _GlassIcon({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62,
      height: 62,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: _softShadow,
      ),
      child: Icon(icon, size: 32, color: color),
    );
  }
}

class _ToolIcon extends StatelessWidget {
  const _ToolIcon({
    required this.label,
    required this.icon,
    required this.gradient,
  });

  final String label;
  final IconData icon;
  final LinearGradient gradient;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 108,
      child: Column(
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: _softShadow,
            ),
            child: Icon(icon, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: DocViewTypography.labelMd.copyWith(
              color: Colors.white,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
