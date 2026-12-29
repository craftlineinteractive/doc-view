import 'dart:math' as math;

import 'package:docview/core/theme/app_theme.dart';
import 'package:docview/core/theme/doc_view_tokens.dart';
import 'package:docview/features/viewer/edit/edit_panel.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final (name, theme) in [
    ('light', AppTheme.lightTheme),
    ('dark', AppTheme.darkTheme),
  ]) {
    testWidgets('Cancel and Done are readable in the $name theme',
        (tester) async {
      await tester.pumpWidget(MaterialApp(
        theme: theme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: EditPanel(
            field: const SizedBox(),
            tools: const SizedBox(),
            onCancel: () {},
            onDone: () {},
          ),
        ),
      ));
      final surface =
          tester.element(find.byType(EditPanel)).tokens.surface;
      for (final label in ['Cancel', 'Done']) {
        final color = tester.widget<Text>(find.text(label)).style!.color!;
        final a = color.computeLuminance() + 0.05;
        final b = surface.computeLuminance() + 0.05;
        expect(math.max(a, b) / math.min(a, b), greaterThan(4.5));
      }
    });
  }

  testWidgets('the action of the hint bar is at the end', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.lightTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        body: EditHintBar(action: SizedBox(key: Key('a'), width: 40)),
      ),
    ));
    expect(
      tester.getRect(find.byKey(const Key('a'))).right,
      tester.getRect(find.byType(EditHintBar)).right - 8,
    );
  });
}
