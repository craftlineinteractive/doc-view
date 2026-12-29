import 'package:docview/core/theme/app_theme.dart';
import 'package:docview/data/repositories/signature_repository.dart';
import 'package:docview/features/tools/sign/widgets/signatures_sheet.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('a saved signature is drawn with its height', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.lightTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SignaturesSheet(
          repository: SignatureRepository(),
          initialSignatures: const [
            SavedSignature(
              id: '1',
              name: 'a',
              strokes: [
                [Offset(0, 0), Offset(1, 1)],
              ],
              aspectRatio: 2,
              createdAtMs: 1,
            ),
          ],
          onSignatureSelected: (_) {},
        ),
      ),
    ));
    await tester.pump();

    final preview = tester.getSize(find.descendant(
      of: find.byKey(const Key('saved_sig_1')),
      matching: find.byWidgetPredicate((widget) =>
          widget is CustomPaint && '${widget.painter}'.contains('Thumb')),
    ));
    expect(preview.height, greaterThan(40));
    expect(preview.width / preview.height, closeTo(2, 0.01));
  });
}
