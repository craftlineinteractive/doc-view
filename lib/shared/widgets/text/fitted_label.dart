import 'package:flutter/material.dart';

/// A short label that gets a little smaller when its words do not fit, so that
/// long translations are neither cut off nor broken inside a word.
class FittedLabel extends StatelessWidget {
  const FittedLabel(
    this.text, {
    required this.style,
    this.maxLines = 1,
    this.minFontSize = 8.5,
    this.textAlign,
    this.textScaler,
    super.key,
  });

  final String text;
  final TextStyle style;
  final int maxLines;

  /// Below this size the label ends in an ellipsis instead.
  final double minFontSize;
  final TextAlign? textAlign;
  final TextScaler? textScaler;

  @override
  Widget build(BuildContext context) {
    final scaler = textScaler ?? MediaQuery.textScalerOf(context);
    return LayoutBuilder(
      builder: (context, constraints) => Text(
        text,
        maxLines: maxLines,
        overflow: TextOverflow.ellipsis,
        textAlign: textAlign,
        textScaler: scaler,
        style: style.copyWith(
          fontSize: _fittingSize(context, scaler, constraints.maxWidth),
        ),
      ),
    );
  }

  double _fittingSize(BuildContext context, TextScaler scaler, double width) {
    final merged = DefaultTextStyle.of(context).style.merge(style);
    final wanted = merged.fontSize ?? 14;
    var size = wanted;
    final painter = TextPainter(
      textDirection: Directionality.of(context),
      textScaler: scaler,
      maxLines: maxLines,
      locale: Localizations.maybeLocaleOf(context),
    );
    while (size > minFontSize) {
      // On an endless line first: once a word is broken, only its part counts.
      painter
        ..text = TextSpan(text: text, style: merged.copyWith(fontSize: size))
        ..layout();
      final longestWord = painter.minIntrinsicWidth;
      painter.layout(maxWidth: width);
      if (longestWord <= width && !painter.didExceedMaxLines) {
        break;
      }
      size = size - 0.5 < minFontSize ? minFontSize : size - 0.5;
    }
    painter.dispose();
    return size;
  }
}
