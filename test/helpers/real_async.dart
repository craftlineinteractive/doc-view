import 'package:flutter_test/flutter_test.dart';

/// Pumps while files are written and isolates run, until [isDone].
Future<void> pumpUntil(
  WidgetTester tester,
  bool Function() isDone, {
  String? reason,
}) async {
  for (var i = 0; i < 300; i++) {
    if (isDone()) return tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 20));
  }
  fail(reason ?? 'It did not happen in time');
}

extension PumpUntilFound on WidgetTester {
  Future<void> pumpUntilFound(Finder finder) =>
      pumpUntil(this, () => finder.evaluate().isNotEmpty, reason: '$finder');
}
