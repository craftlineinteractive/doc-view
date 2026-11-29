import 'package:docview/data/models/pdf_text_box.dart';
import 'package:docview/features/tools/add_text/widgets/text_box_overlay.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('TextBoxOverlay handles hit-test correctly and triggers move, delete, and rotate', (tester) async {
    var deleted = false;
    var movedRect = Rect.zero;
    var moveEndedRect = Rect.zero;
    var rotatedAngle = 0.0;
    var rotateEndedAngle = 0.0;

    final box = PdfTextBox(
      id: 'box_1',
      pageIndex: 0,
      bounds: const Rect.fromLTWH(100, 100, 120, 40),
      text: 'Interactive Box',
      fontSize: 14,
      colorValue: 0xFF000000,
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 600,
            height: 800,
            child: Stack(
              children: [
                TextBoxOverlay(
                  box: box,
                  isSelected: true,
                  pageSize: const Size(600, 800),
                  onTap: () {},
                  onMoved: (r) => movedRect = r,
                  onMoveEnd: (r) => moveEndedRect = r,
                  onResized: (_) {},
                  onTextChanged: (_) {},
                  onDeleted: () => deleted = true,
                  onEditingComplete: () {},
                  onRotated: (a) => rotatedAngle = a,
                  onRotateEnd: (a) => rotateEndedAngle = a,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // 1. Verify delete button is present and hittable despite negative offset from content
    final deleteHandle = find.byKey(const Key('text_box_delete_handle'));
    expect(deleteHandle, findsOneWidget);
    await tester.tap(deleteHandle);
    await tester.pumpAndSettle();
    expect(deleted, isTrue);

    // 2. Verify move handle is present and can be dragged
    final moveHandle = find.byKey(const Key('text_box_move_handle'));
    expect(moveHandle, findsOneWidget);

    await tester.drag(moveHandle, const Offset(30, 20));
    await tester.pumpAndSettle();

    expect(movedRect.left, 130);
    expect(movedRect.top, 120);
    expect(moveEndedRect.left, 130);
    expect(moveEndedRect.top, 120);

    // 3. Verify rotate handle and degree badge
    final rotateHandle = find.byKey(const Key('text_box_rotate_handle'));
    expect(rotateHandle, findsOneWidget);
    expect(find.byKey(const Key('text_box_degree_badge')), findsOneWidget);
    expect(find.text('0°'), findsOneWidget);

    await tester.drag(rotateHandle, const Offset(50, 0));
    await tester.pumpAndSettle();

    expect(rotatedAngle, isNonZero);
    expect(rotateEndedAngle, equals(rotatedAngle));
  });
}
