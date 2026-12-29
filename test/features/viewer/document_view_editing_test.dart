import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:offline_document_viewer/offline_document_viewer.dart';

import '../../helpers/fake_web_view.dart';

void main() {
  final letter = File('test/fixtures/edit/letter.docx').readAsBytesSync();

  Future<(FakeWebView, DocumentViewController)> open(
    WidgetTester tester, {
    void Function(String id, String text)? onEditTap,
    void Function(DocumentFailure)? onFailure,
  }) async {
    final page = FakeWebView.install(tester);
    final controller = DocumentViewController();
    addTearDown(controller.dispose);
    final source = DocumentSource.bytes(letter, name: 'letter.docx');
    await tester.pumpWidget(MaterialApp(
      home: DocumentView(
        source: source,
        controller: controller,
        placeholderBuilder: (_) => const Text('loading'),
        errorBuilder: (_, _) => const Text('failed'),
        onEditTap: onEditTap,
        onFailure: onFailure,
      ),
    ));
    await page.load(tester);
    expect(find.text('loading'), findsNothing);
    return (page, controller);
  }

  testWidgets('the page is told when editing starts and ends', (tester) async {
    final (page, controller) = await open(tester);
    await controller.setEditing(true);
    await controller.setEditing(false);
    expect(
      [for (final m in page.messages) (m.type, m.payload['on'])],
      [('editMode', true), ('editMode', false)],
    );
  });

  testWidgets('a tapped paragraph is handed on with its text', (tester) async {
    final taps = <(String, String)>[];
    final (page, _) =
        await open(tester, onEditTap: (id, text) => taps.add((id, text)));
    page.pageSends('editTap', {'id': '4', 'text': 'Dear reader'});
    expect(taps, [('4', 'Dear reader')]);
  });

  testWidgets('new bytes are drawn in place, without the placeholder',
      (tester) async {
    final (page, controller) = await open(tester);
    final bytes = Uint8List.fromList(List.generate(600000, (i) => i % 251));
    var isDone = false;
    final replaced =
        controller.replaceBytes(bytes).then((_) => isDone = true);
    await tester.pump();
    expect(find.text('loading'), findsNothing);
    expect(page.lastDocument, bytes);
    expect(isDone, isFalse);

    page.pageSends('rendered', {
      'units': 2,
      'outline': ['New heading'],
    });
    await replaced;
    expect(controller.info!.outline, ['New heading']);
    expect(controller.info!.unitCount, 2);
  });

  testWidgets('a second change waits until the first is drawn',
      (tester) async {
    final (page, controller) = await open(tester);
    final first = controller.replaceBytes(Uint8List.fromList([1]));
    final second = controller.replaceBytes(Uint8List.fromList([2]));
    await tester.pump();
    expect(page.lastDocument, [1]);
    page.pageSends('rendered');
    await first;
    await tester.pump();
    expect(page.lastDocument, [2]);
    page.pageSends('rendered');
    await second;
  });

  testWidgets('a page that can not draw the change keeps the old view',
      (tester) async {
    final failures = <DocumentFailure>[];
    final (page, controller) = await open(tester, onFailure: failures.add);
    final replaced = controller.replaceBytes(Uint8List.fromList([1]));
    final expectation = expectLater(replaced, throwsA(isA<RendererFailure>()));
    await tester.pump();
    page.pageSends('error', {'code': 'render_failed', 'detail': 'x'});
    await expectation;
    await tester.pump();
    expect(find.text('failed'), findsNothing);
    expect(failures, isEmpty);
    expect(controller.status, DocumentViewStatus.ready);
  });

  testWidgets('a page that does not answer ends the wait', (tester) async {
    final (_, controller) = await open(tester);
    final replaced = controller.replaceBytes(Uint8List.fromList([1]));
    final expectation = expectLater(replaced, throwsA(isA<RendererFailure>()));
    await tester.pump(const Duration(seconds: 21));
    await expectation;
    expect(find.text('failed'), findsNothing);
  });
}
