import 'package:docview/shared/widgets/text/fitted_label.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const style = TextStyle(fontSize: 12, letterSpacing: 0);

  Future<double> sizeOf(WidgetTester tester, String text, double width, {int maxLines = 2}) async {
    await tester.pumpWidget(MaterialApp(
      home: Center(
        child: SizedBox(
          width: width,
          child: FittedLabel(text, style: style, maxLines: maxLines),
        ),
      ),
    ));
    return tester.widget<Text>(find.text(text)).style!.fontSize!;
  }

  // The test font draws every letter as wide as the font size.
  testWidgets('a label that fits keeps its size', (tester) async {
    expect(await sizeOf(tester, 'Sign PDF', 60), 12);
  });

  testWidgets('a long word gets smaller instead of breaking', (tester) async {
    expect(await sizeOf(tester, 'Signature', 90), 10);
  });

  testWidgets('a label with too many lines gets smaller', (tester) async {
    expect(await sizeOf(tester, 'abcd efgh', 100, maxLines: 1), 11);
  });

  testWidgets('it stops at the smallest size', (tester) async {
    expect(await sizeOf(tester, 'Unterschriften', 40), 8.5);
  });
}
