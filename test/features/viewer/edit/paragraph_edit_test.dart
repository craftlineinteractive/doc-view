import 'dart:io';

import 'package:docview/core/theme/app_theme.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/services/billing/billing_providers.dart';
import 'package:docview/data/services/billing/tool_usage_controller.dart';
import 'package:docview/data/services/edit/paragraph_editor.dart';
import 'package:docview/features/viewer/edit/edit_top_bar.dart';
import 'package:docview/features/viewer/edit/paragraph_panel.dart';
import 'package:docview/features/viewer/edit/pdf_edit_menu.dart';
import 'package:docview/features/viewer/edit/styled_text_controller.dart';
import 'package:docview/features/viewer/office_viewer_screen.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:docview/shared/widgets/reader/reader_bottom_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/edit_environment.dart';
import '../../../helpers/fake_web_view.dart';
import '../../../helpers/real_async.dart';

void main() {
  group('the text of a paragraph', () {
    const a = atomCharacter;

    StyledTextController controllerOf(
      List<StyledRun> runs, [
      List<String> labels = const [],
    ]) {
      final controller = StyledTextController(runs, labels);
      addTearDown(controller.dispose);
      return controller;
    }

    /// Replaces a part, as a keyboard does.
    void type(StyledTextController controller, int start, int end, String text,
        {TextRange composing = TextRange.empty}) {
      controller.value = TextEditingValue(
        text: controller.text.replaceRange(start, end, text),
        selection: TextSelection.collapsed(offset: start + text.length),
        composing: composing,
      );
    }

    void select(StyledTextController controller, int start, int end) =>
        controller.selection =
            TextSelection(baseOffset: start, extentOffset: end);

    test('typed letters look like the letter before them', () {
      final controller = controllerOf(const [
        StyledRun('ab', bold: true),
        StyledRun('cd'),
      ]);
      type(controller, 2, 2, 'X');
      type(controller, 5, 5, 'Y');
      type(controller, 0, 0, 'Z');
      expect(controller.runs, const [
        StyledRun('ZabX', bold: true),
        StyledRun('cdY'),
      ]);
    });

    test('text typed over other text takes its look', () {
      final controller = controllerOf(const [
        StyledRun('ab'),
        StyledRun('cd', italic: true),
      ]);
      type(controller, 2, 4, 'new');
      expect(controller.runs, const [
        StyledRun('ab'),
        StyledRun('new', italic: true),
      ]);
    });

    test('a title that is erased and typed again stays bold', () {
      final controller = controllerOf(const [
        StyledRun('Q1', bold: true),
        StyledRun(' plan'),
      ]);
      type(controller, 0, 7, '');
      expect(controller.look.bold, isTrue);
      type(controller, 0, 0, 'Q');
      type(controller, 1, 1, '2');
      expect(controller.runs, const [StyledRun('Q2', bold: true)]);

      final empty = StyledTextController(
        const [],
        const [],
        emptyLook: const StyledRun('', bold: true),
      );
      addTearDown(empty.dispose);
      type(empty, 0, 0, 'New');
      expect(empty.runs, const [StyledRun('New', bold: true)]);
    });

    test('the buttons change the selected letters', () {
      final controller = controllerOf(const [StyledRun('one two')]);
      select(controller, 4, 7);
      expect(controller.look.bold, isFalse);
      controller.toggle(bold: true);
      expect(controller.look.bold, isTrue);
      expect(controller.runs, const [
        StyledRun('one '),
        StyledRun('two', bold: true),
      ]);
      select(controller, 0, 7);
      expect(controller.look.bold, isFalse, reason: 'only a part is bold');
      controller.toggle(bold: true);
      controller.toggle(underline: true);
      expect(controller.runs,
          const [StyledRun('one two', bold: true, underline: true)]);
      controller.toggle(bold: true);
      expect(controller.runs, const [StyledRun('one two', underline: true)]);
    });

    test('a button without a selection is for what is typed next', () {
      final controller = controllerOf(const [StyledRun('ab')]);
      select(controller, 2, 2);
      controller.toggle(italic: true);
      expect(controller.look.italic, isTrue);
      type(controller, 2, 2, 'c');
      type(controller, 3, 3, 'd');
      expect(controller.runs,
          const [StyledRun('ab'), StyledRun('cd', italic: true)]);
      controller.toggle(italic: true);
      select(controller, 0, 0);
      expect(controller.look.italic, isFalse);
      select(controller, 4, 4);
      expect(controller.look.italic, isTrue, reason: 'moving forgets it');
    });

    test('a link or picture stays, whatever is erased', () {
      final controller =
          controllerOf(const [StyledRun('see $a now')], ['page 3']);
      type(controller, 4, 5, '');
      expect(controller.text, 'see $a now');
      expect(controller.selection.baseOffset, 4);
      type(controller, 0, 9, '');
      expect(controller.text, a);
      type(controller, 0, 1, 'new');
      expect(controller.text, 'new$a');
      expect(controller.selection.baseOffset, 3);
      controller.clear();
      expect(controller.text, a);
    });

    test('a pasted picture sign is dropped', () {
      final controller = controllerOf(const [StyledRun('ab $a')], ['']);
      type(controller, 1, 1, 'x${a}y');
      expect(controller.text, 'axyb $a');
      expect(controller.selection.baseOffset, 3);
    });

    test('Hindi letters keep forming while they are typed', () {
      final controller = controllerOf(const [StyledRun('अ ', bold: true)]);
      type(controller, 2, 2, 'न',
          composing: const TextRange(start: 2, end: 3));
      type(controller, 2, 3, 'नम',
          composing: const TextRange(start: 2, end: 4));
      type(controller, 2, 4, 'नमस्ते',
          composing: const TextRange(start: 2, end: 8));
      expect(controller.value.composing, const TextRange(start: 2, end: 8));
      expect(controller.runs, const [StyledRun('अ नमस्ते', bold: true)]);
    });

    test('an emoji is never split', () {
      final controller = controllerOf(const [StyledRun('a😀b')]);
      type(controller, 1, 3, '😃');
      expect(controller.runs, const [StyledRun('a😃b')]);
    });

    testWidgets('shows looks and the names of locked parts', (tester) async {
      final controller = controllerOf(
        const [StyledRun('go to '), StyledRun(a), StyledRun('!', bold: true)],
        ['page 3'],
      );
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(body: TextField(controller: controller, maxLines: null)),
      ));
      expect(find.text('page 3'), findsOneWidget);
      await tester.tap(find.byType(TextField));
      await tester.pump();
      select(controller, 0, 7);
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  });

  group('the viewer', () {
    late EditEnvironment environment;
    late ToolUsageController usage;
    final letter = File('test/fixtures/edit/letter.docx').readAsBytesSync();
    final deck = File('test/fixtures/edit/deck.pptx').readAsBytesSync();

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      environment = EditEnvironment();
      usage = ToolUsageController(prefs: await SharedPreferences.getInstance());
      await usage.ensureLoaded();
    });

    Widget app(
      Widget home, {
      Locale locale = const Locale('en'),
      List<GoRoute> routes = const [],
    }) {
      final router = GoRouter(
        routes: [GoRoute(path: '/', builder: (_, _) => home), ...routes],
      );
      addTearDown(router.dispose);
      return ProviderScope(
        overrides: [
          for (final o in environment.overrides) o,
          isPremiumProvider.overrideWithValue(false),
          locksActiveProvider.overrideWithValue(true),
          toolUsageControllerProvider.overrideWithValue(usage),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          theme: AppTheme.lightTheme,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
    }

    void setScreen(WidgetTester tester, Size size, [double textScale = 1]) {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      tester.platformDispatcher.textScaleFactorTestValue = textScale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    }

    Future<FakeWebView> open(
      WidgetTester tester,
      DocFile file, {
      Locale locale = const Locale('en'),
    }) async {
      final page = FakeWebView.install(tester);
      await tester.pumpWidget(app(
        OfficeViewerScreen(key: ValueKey(file.path), file: file),
        locale: locale,
      ));
      await page.load(tester);
      await tester.pump(const Duration(seconds: 1));
      return page;
    }

    Future<void> startEditing(WidgetTester tester) async {
      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester.pumpUntilFound(find.byType(EditTopBar));
      await tester.pump(const Duration(milliseconds: 500));
    }

    /// The first paragraph with text that can be edited.
    (String, String) paragraphOf(List<int> bytes, ParagraphDialect dialect) {
      final editor = ParagraphEditor(
        dialect == ParagraphDialect.word ? letter : deck,
        dialect,
      );
      for (var i = 0; i < 40; i++) {
        final id =
            dialect == ParagraphDialect.word ? '$i' : 'ppt/slides/slide1.xml#$i';
        for (final text in _texts) {
          try {
            editor.open(id, text, const []);
            return (id, text);
          } on EditRefused catch (_) {}
        }
      }
      throw StateError('no paragraph');
    }

    testWidgets('has Edit for new Word and PowerPoint files only',
        (tester) async {
      for (final (name, canEdit) in [
        ('a.docx', true), ('a.docm', true), ('a.pptx', true), //
        ('a.pptm', true), ('a.doc', false), ('a.ppt', false),
        ('a.rtf', false), ('a.odt', false), ('a.odp', false),
      ]) {
        final file = environment.addFile(name, letter);
        FakeWebView.install(tester);
        await tester.pumpWidget(
          app(OfficeViewerScreen(key: ValueKey(name), file: file)),
        );
        await tester.pump();
        expect(
          find.byIcon(Icons.edit_outlined),
          canEdit ? findsOneWidget : findsNothing,
          reason: name,
        );
      }
    });

    for (final dialect in ParagraphDialect.values) {
      testWidgets('changes a paragraph of a ${dialect.name} file',
          (tester) async {
        setScreen(tester, const Size(360, 720));
        final isWord = dialect == ParagraphDialect.word;
        final original = isWord ? letter : deck;
        final (id, text) = paragraphOf(original, dialect);
        final file =
            environment.addFile(isWord ? 'a.docx' : 'a.pptx', original);
        final page = await open(tester, file);
        await startEditing(tester);
        expect(page.messages.last.payload, {'on': true});
        expect(find.byType(ReaderBottomRow), findsNothing);
        expect(find.text('Tap what you want to change.'), findsOneWidget);

        page.pageSends('editTap', {'id': id, 'text': text});
        await tester.pumpUntilFound(find.byType(ParagraphPanel));
        await tester.pump(const Duration(seconds: 1));
        await tester.enterText(find.byType(TextField), 'Changed text');
        await tester.pump();
        final typed = tester
            .widget<EditTopBar>(find.byType(EditTopBar))
            .session
            .openInput!() as SetParagraph;
        expect((typed.id, typed.runs.first.text), (id, 'Changed text'));
        page.messages.clear();
        await tester.tap(find.text('Done'));
        await pumpUntil(
          tester,
          () => page.types.contains('bytesEnd'),
        );
        expect(find.byType(ParagraphPanel), findsNothing);
        final editor = ParagraphEditor(page.lastDocument, dialect);
        expect(
          editor.open(id, 'Changed text', const []).runs.first.text,
          'Changed text',
        );
        page.pageSends('rendered', {'units': 1, 'outline': <String>[]});
        await tester.pump();

        final session =
            tester.widget<EditTopBar>(find.byType(EditTopBar)).session;
        await tester.tap(find.text('Save'));
        await pumpUntil(
            tester, () => session.saved != null && !session.isBusy);
        expect(
          File(session.saved!.file.path).readAsBytesSync(),
          page.lastDocument,
        );
        expect(File(file.path).readAsBytesSync(), original);

        // Undo draws the earlier version.
        page.messages.clear();
        await tester.tap(find.byIcon(Icons.undo_rounded));
        await pumpUntil(tester, () => page.types.contains('bytesEnd'));
        expect(page.lastDocument, original);
        page.pageSends('rendered', {'units': 1, 'outline': <String>[]});
        await tester.pump();
      });
    }

    testWidgets('says that a header, picture or chart can not be edited',
        (tester) async {
      final (id, text) = paragraphOf(letter, ParagraphDialect.word);
      final page = await open(tester, environment.addFile('a.docx', letter));
      await startEditing(tester);
      page.pageSends('editTap', {'id': '', 'text': ''});
      await tester.pump();
      expect(find.text("This part can't be edited here."), findsOneWidget);

      // It does not close a text that is being changed.
      page.pageSends('editTap', {'id': id, 'text': text});
      await tester.pumpUntilFound(find.byType(ParagraphPanel));
      page.pageSends('editTap', {'id': '', 'text': ''});
      await tester.pump();
      expect(find.byType(ParagraphPanel), findsOneWidget);
    });

    testWidgets('takes the text when another paragraph is tapped',
        (tester) async {
      final (id, text) = paragraphOf(letter, ParagraphDialect.word);
      final page = await open(tester, environment.addFile('a.docx', letter));
      await startEditing(tester);
      page.pageSends('editTap', {'id': id, 'text': text});
      await tester.pumpUntilFound(find.byType(ParagraphPanel));
      await tester.enterText(find.byType(TextField), 'First');
      await tester.pump();
      page.pageSends('editTap', {'id': '99999', 'text': 'nothing'});
      await tester
          .pumpUntilFound(find.text("This part can't be edited here."));
      expect(find.byType(ParagraphPanel), findsNothing);
      final session =
          tester.widget<EditTopBar>(find.byType(EditTopBar)).session;
      await pumpUntil(tester, () => session.edits.isNotEmpty);
      expect((session.edits.single as SetParagraph).runs.first.text, 'First');
      await pumpUntil(tester, () => page.types.contains('bytesEnd'));
      page.pageSends('rendered', {'units': 1, 'outline': <String>[]});
      await tester.pump();

      // Nothing changed: nothing to save.
      page.pageSends('editTap', {'id': id, 'text': 'First'});
      await tester.pumpUntilFound(find.byType(ParagraphPanel));
      await tester.tap(find.text('Done'));
      await tester.pump(const Duration(seconds: 1));
      expect(session.edits, hasLength(1));

      // Discard shows the file again.
      page.messages.clear();
      await tester.binding.handlePopRoute();
      await tester.pumpUntilFound(find.text('Discard'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Discard'));
      await pumpUntil(tester, () => page.types.contains('bytesEnd'));
      expect(page.lastDocument, letter);
      expect(page.messages.any((m) => m.payload['on'] == false), isTrue);
      page.pageSends('rendered', {'units': 1, 'outline': <String>[]});
      await tester.pump();
      expect(find.byType(ReaderBottomRow), findsOneWidget);
    });

    testWidgets('its panel fits above the keyboard', (tester) async {
      final (id, text) = paragraphOf(letter, ParagraphDialect.word);
      for (final (locale, size) in [
        (const Locale('de'), const Size(360, 640)),
        (const Locale('ar'), const Size(360, 640)),
        (const Locale('hi'), const Size(720, 360)),
      ]) {
        setScreen(tester, size, 1.3);
        final page = await open(
          tester,
          environment.addFile('${locale.languageCode}.docx', letter),
          locale: locale,
        );
        await startEditing(tester);
        page.pageSends('editTap', {'id': id, 'text': text});
        await tester.pumpUntilFound(find.byType(ParagraphPanel));
        tester.view.viewInsets = FakeViewPadding(bottom: size.height * 0.45);
        await tester.pump(const Duration(milliseconds: 400));
        await tester.enterText(find.byType(TextField), 'مرحبا ' * 80);
        await tester.pump();
        expect(tester.takeException(), isNull, reason: '$locale');
        final panel = tester.getRect(find.byType(ParagraphPanel));
        expect(panel.bottom, lessThanOrEqualTo(size.height * 0.55 + 1));
        expect(panel.top, greaterThan(40), reason: 'the page stays visible');
        expect(
          tester.widget<TextField>(find.byType(TextField)).textDirection,
          TextDirection.rtl,
        );
        for (final icon in [
          Icons.format_bold_rounded,
          Icons.format_italic_rounded,
          Icons.format_underlined_rounded,
        ]) {
          final button = tester.getSize(
            find.ancestor(of: find.byIcon(icon), matching: find.byType(IconButton)),
          );
          expect(button.shortestSide, greaterThanOrEqualTo(48));
        }
        tester.view.resetViewInsets();
      }
    });

    testWidgets('the PDF menu opens the tools with the open file',
        (tester) async {
      final opened = <(String, Object?)>[];
      var pages = 0;
      GoRoute tool(String path) => GoRoute(
            path: path,
            builder: (_, state) {
              opened.add((path, state.extra));
              return const Scaffold(body: Text('tool'));
            },
          );
      await tester.pumpWidget(app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showPdfEditMenu(
              context,
              path: '/a.pdf',
              onManagePages: () => pages++,
            ),
            child: const Text('Open'),
          ),
        ),
        routes: [tool('/tools/add-text'), tool('/tools/sign')],
      ));
      for (final label in ['Add text', 'Sign', 'Manage pages']) {
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        await tester.tap(find.textContaining(RegExp('^$label', caseSensitive: false)));
        await tester.pumpAndSettle();
        if (label != 'Manage pages') {
          expect(find.text('tool'), findsOneWidget);
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
        }
      }
      expect({for (final (path, _) in opened) path},
          {'/tools/add-text', '/tools/sign'});
      expect((opened.first.$2! as Map)['filePath'], '/a.pdf');
      expect(pages, 1);
    });

    testWidgets('a PDF with a password can not be edited', (tester) async {
      await tester.pumpWidget(app(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showPdfEditMenu(
                context,
                path: '/a.pdf',
                hasPassword: true,
                onManagePages: () {},
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(
        find.text("Files with a password can't be edited here."),
        findsOneWidget,
      );
      expect(find.byType(BottomSheet), findsNothing);
    });

    testWidgets('six buttons fit a small screen', (tester) async {
      for (final code in ['de', 'hi']) {
        setScreen(tester, const Size(360, 640), 1.3);
        final l10n = await AppLocalizations.delegate.load(Locale(code));
        await tester.pumpWidget(app(
          Scaffold(
            body: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: ReaderBottomRow.sideMargin,
              ),
              child: ReaderBottomRow(items: [
                for (final label in [
                  l10n.editAction,
                  l10n.readerActionHorizontal,
                  l10n.readerActionRotate,
                  l10n.readerActionSearch,
                  l10n.readerActionInvert,
                  l10n.readerActionShare,
                ])
                  ReaderBottomRowItem(
                    icon: Icons.edit_outlined,
                    label: label,
                    onTap: () {},
                  ),
              ]),
            ),
          ),
          locale: Locale(code),
        ));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        for (final button in tester.widgetList(find.descendant(
          of: find.byType(ReaderBottomRow),
          matching: find.byType(InkWell),
        ))) {
          expect(
            tester.getSize(find.byWidget(button)).shortestSide,
            greaterThanOrEqualTo(48),
          );
        }
      }
    });
  });
}

/// Texts of the test files.
const _texts = ['Sales went up by 12% this year.', 'Shown first'];
