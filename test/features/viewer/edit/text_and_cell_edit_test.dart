import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:docview/core/theme/app_theme.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/models/spreadsheet_data.dart';
import 'package:docview/data/services/billing/billing_providers.dart';
import 'package:docview/data/services/billing/tool_usage_controller.dart';
import 'package:docview/features/viewer/edit/cell_panel.dart';
import 'package:docview/features/viewer/edit/edit_flow.dart';
import 'package:docview/features/viewer/edit/edit_session_controller.dart';
import 'package:docview/features/viewer/edit/edit_top_bar.dart';
import 'package:docview/features/viewer/edit/text_edit_view.dart';
import 'package:docview/features/viewer/viewer_screen.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:docview/shared/widgets/spreadsheet/spreadsheet_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/edit_environment.dart';
import '../../../helpers/real_async.dart';

void main() {
  late EditEnvironment environment;
  late ToolUsageController usage;
  late GoRouter router;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    environment = EditEnvironment();
    usage = ToolUsageController(prefs: await SharedPreferences.getInstance());
    await usage.ensureLoaded();
  });

  /// Shows [file] in the viewer, opened from a list of files or, as from
  /// another app, without one.
  Future<void> open(
    WidgetTester tester,
    DocFile file, {
    Locale locale = const Locale('en'),
    Size size = const Size(360, 720),
    double textScale = 1,
    bool fromFiles = true,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    router = GoRouter(
      initialLocation: fromFiles ? '/' : '/viewer',
      initialExtra: file,
      routes: [
        for (final path in ['/', '/home'])
          GoRoute(
            path: path,
            builder: (_, _) => const Scaffold(body: Text('Files')),
          ),
        GoRoute(
          path: '/viewer',
          builder: (_, state) => ViewerScreen(file: state.extra! as DocFile),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(ProviderScope(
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
    ));
    if (fromFiles) router.push('/viewer', extra: file);
    await tester.pumpUntilFound(find.byIcon(Icons.edit_outlined));
    await tester.pump(const Duration(seconds: 1));
  }

  Future<EditSessionController> startEditing(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpUntilFound(find.byType(EditTopBar));
    await tester.pump(const Duration(seconds: 1));
    return tester.widget<EditTopBar>(find.byType(EditTopBar)).session;
  }

  /// Until every change is in the session and on the screen.
  Future<void> settle(WidgetTester tester, EditSessionController session) async {
    await tester.pump(const Duration(seconds: 1));
    await pumpUntil(
      tester,
      () =>
          !session.isBusy &&
          find.byType(LinearProgressIndicator).evaluate().isEmpty,
    );
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> save(WidgetTester tester, EditSessionController session) async {
    await tester.tap(find.text('Save'));
    await pumpUntil(tester, () => session.saved != null && !session.isBusy);
  }

  group('a text file', () {
    String lines(int count) =>
        [for (var i = 0; i < count; i++) 'line $i'].join('\n');

    TextField field(WidgetTester tester) =>
        tester.widget(find.byType(TextField));

    /// Where the field shows the character at [offset] of its text.
    double topOf(WidgetTester tester, String text) {
      final editable = tester
          .state<EditableTextState>(find.byType(EditableText))
          .renderEditable;
      final offset = field(tester).controller!.text.indexOf(text);
      return editable
          .localToGlobal(editable
              .getLocalRectForCaret(TextPosition(offset: offset))
              .topLeft)
          .dy;
    }

    Future<void> scrollReader(WidgetTester tester, double by) async {
      final position = tester
          .state<ScrollableState>(find
              .descendant(
                of: find.byType(ListView),
                matching: find.byType(Scrollable),
              )
              .first)
          .position;
      position.jumpTo(by);
      await tester.pump();
    }

    for (final (name, count) in [('small', 400), ('large', 9000)]) {
      testWidgets('that is $name opens at the same place', (tester) async {
        final file = environment.addFile('a.txt', utf8.encode(lines(count)));
        await open(tester, file);
        final at = count ~/ 2;
        await tester.pumpUntilFound(find.text('line 0'));
        final height = tester.getSize(find.text('line 0')).height;
        await scrollReader(tester, at * height + 9);
        final before = tester.getRect(find.text('line ${at + 3}'));

        await startEditing(tester);
        expect(topOf(tester, 'line ${at + 3}\n'), closeTo(before.top, 2));
        expect(tester.testTextInput.isVisible, isFalse);
      });
    }

    testWidgets('looks the same while it is edited', (tester) async {
      final file = environment.addFile('a.txt', utf8.encode('one'));
      await open(tester, file);
      await tester.pumpUntilFound(find.text('one'));
      final read = tester
          .widget<RichText>(find.descendant(
            of: find.text('one'),
            matching: find.byType(RichText),
          ))
          .text
          .style!;
      await startEditing(tester);
      final edited =
          tester.widget<EditableText>(find.byType(EditableText)).style;
      expect(edited.fontWeight, read.fontWeight);
      expect(edited.fontFamily, read.fontFamily);
      expect(edited.fontSize, read.fontSize);
    });

    testWidgets('is typed in, undone, redone and saved', (tester) async {
      final original = utf8.encode('one\r\ntwo\r\nthree');
      final file = environment.addFile('a.txt', original);
      await open(tester, file);
      final session = await startEditing(tester);
      expect(field(tester).controller!.text, 'one\ntwo\nthree');

      await tester.enterText(find.byType(TextField), 'one\ntwo!\nthree');
      await settle(tester, session);
      await tester.enterText(find.byType(TextField), 'one\ntwo!\nthree\nfour');
      // Undo right away, before the pause after typing.
      await tester.pump();
      await tester.tap(find.byIcon(Icons.undo_rounded));
      await settle(tester, session);
      final controller = field(tester).controller!;
      expect(controller.text, 'one\ntwo!\nthree');
      expect(controller.selection.baseOffset, controller.text.length);
      await tester.tap(find.byIcon(Icons.undo_rounded));
      await settle(tester, session);
      expect(controller.text, 'one\ntwo\nthree');
      expect(controller.selection.baseOffset, 'one\ntwo'.length);
      await tester.tap(find.byIcon(Icons.redo_rounded));
      await settle(tester, session);
      expect(controller.text, 'one\ntwo!\nthree');

      // Save takes what was typed a moment ago.
      await tester.enterText(find.byType(TextField), 'one\ntwo?\nthree');
      await tester.pump();
      await save(tester, session);
      expect(
        File(session.saved!.file.path).readAsBytesSync(),
        utf8.encode('one\r\ntwo?\r\nthree'),
      );
      expect(File(file.path).readAsBytesSync(), original);
    });

    testWidgets('keeps what is typed while it is being saved', (tester) async {
      await open(tester, environment.addFile('a.txt', utf8.encode('one')));
      final session = await startEditing(tester);
      final release = Completer<void>();
      environment.holdSaves = release.future;
      await tester.enterText(find.byType(TextField), 'one A');
      await tester.pump();
      await tester.tap(find.text('Save'));
      await pumpUntil(tester, () => session.isSaving);
      await tester.enterText(find.byType(TextField), 'one A B');
      await tester.pump(const Duration(milliseconds: 700));
      await tester.enterText(find.byType(TextField), 'one A B C');
      await tester.pump();
      release.complete();
      await pumpUntil(tester, () => session.saved != null && !session.isBusy);
      expect(field(tester).controller!.text, 'one A B C');
      await settle(tester, session);
      expect(field(tester).controller!.text, 'one A B C');
      expect((session.edits.single as ReplaceText).text, 'one A B C');
    });

    testWidgets('asks before Back throws away new letters', (tester) async {
      await open(tester, environment.addFile('a.txt', utf8.encode('one')));
      await startEditing(tester);
      await tester.enterText(find.byType(TextField), 'one more');
      await tester.pump();
      await tester.binding.handlePopRoute();
      await tester.pumpUntilFound(find.text('Save your changes?'));

      await tester.tap(find.text('Discard'));
      await pumpUntil(
        tester,
        () => find.byType(EditTopBar).evaluate().isEmpty,
      );
      expect(find.text('one'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Files'), findsOneWidget);
    });

    testWidgets('keeps the letters when Android closes the app',
        (tester) async {
      final file = environment.addFile('a.txt', utf8.encode('one'));
      await open(tester, file);
      await startEditing(tester);
      await tester.enterText(find.byType(TextField), 'one more');
      await tester.pump();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      final folder = Directory('${environment.root.path}/drafts');
      await pumpUntil(
        tester,
        () => folder.existsSync() && folder.listSync().isNotEmpty,
      );
      // Saving and loading run one after the other, in this zone.
      List<DocumentEdit>? draft;
      environment.drafts.load(file.path).then((edits) => draft = edits);
      await pumpUntil(tester, () => draft != null);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      expect((draft!.single as ReplaceText).text, 'one more');
    });

    testWidgets('that is large can be changed far from the first tap',
        (tester) async {
      final text = lines(9000);
      final file = environment.addFile('a.txt', utf8.encode(text));
      await open(tester, file);
      final session = await startEditing(tester);
      expect(
        field(tester).controller!.text.length,
        lessThan(text.length ~/ 2),
        reason: 'typing in all of a large text is slow',
      );

      final scroll = tester
          .state<ScrollableState>(find
              .descendant(
                of: find.byType(TextEditView),
                matching: find.byType(Scrollable),
              )
              .first)
          .position;
      final height =
          topOf(tester, 'line 1\n') - topOf(tester, 'line 0\n');
      scroll.jumpTo(8000 * height);
      await tester.pump();
      await tester.pump();
      final line = find.text('line 8003');
      final top = tester.getTopLeft(line).dy;
      await tester.tapAt(tester.getTopRight(line).translate(-1, 10));
      await tester.pump();
      await tester.pump();

      final controller = field(tester).controller!;
      expect(topOf(tester, 'line 8003\n'), closeTo(top, 2));
      expect(
        controller.text.substring(0, controller.selection.baseOffset),
        endsWith('\nline 8003'),
      );
      expect(tester.testTextInput.isVisible, isTrue);

      final caret = controller.selection.baseOffset;
      tester.testTextInput.updateEditingValue(TextEditingValue(
        text: controller.text.replaceRange(caret, caret, '!'),
        selection: TextSelection.collapsed(offset: caret + 1),
      ));
      await settle(tester, session);
      expect(
        (session.edits.single as ReplaceText).text,
        text.replaceFirst('line 8003\n', 'line 8003!\n'),
      );

      // Undo of a change that is far away goes there.
      scroll.jumpTo(scroll.minScrollExtent);
      await tester.pump();
      await tester.tap(find.byIcon(Icons.undo_rounded));
      await settle(tester, session);
      expect(topOf(tester, 'line 8003\n'), inInclusiveRange(60, 720));
    });

    testWidgets('over 1 MB says so instead', (tester) async {
      final file = environment.addFile(
        'a.txt',
        utf8.encode('0123456789\n' * 100000),
      );
      await open(tester, file);
      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester
          .pumpUntilFound(find.text('This file is too large to edit here.'));
      expect(find.byType(EditTopBar), findsNothing);
    });
  });

  group('a table', () {
    final book = File('test/fixtures/edit/book.xlsx').readAsBytesSync();

    SheetData sheet(WidgetTester tester) =>
        tester.widget<SpreadsheetGrid>(find.byType(SpreadsheetGrid)).sheet;

    Finder input() => find.descendant(
          of: find.byType(CellPanel),
          matching: find.byType(TextField),
        );

    String typed(WidgetTester tester) =>
        tester.widget<TextField>(input()).controller!.text;

    /// Taps a cell by its place, also when it is empty.
    Future<void> tapCell(WidgetTester tester, int row, int column) async {
      final data = sheet(tester);
      final position = tester.getTopLeft(find.byType(SpreadsheetGrid)) +
          Offset(
            48 + data.columnOffset(column) + data.columnWidth(column) / 2,
            28 + data.rowOffset(row) + data.rowHeight(row) / 2,
          );
      await tester.tapAt(position);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump(const Duration(milliseconds: 400));
    }

    Future<void> openCell(WidgetTester tester, int row, int column) async {
      await tapCell(tester, row, column);
      await tester.pumpUntilFound(input());
    }

    Future<void> change(
      WidgetTester tester,
      EditSessionController session,
      String text,
    ) async {
      await tester.enterText(input(), text);
      await tester.pump();
      await tester.tap(find.text('Done'));
      await settle(tester, session);
    }

    testWidgets('opens a cell with its formula or value and shows the result',
        (tester) async {
      await open(
        tester,
        environment.addFile('book.xlsx', book),
        size: const Size(900, 720),
      );
      final session = await startEditing(tester);

      await openCell(tester, 1, 3);
      expect(typed(tester), '=B2*C2');
      await tester.tap(find.text('Cancel'));
      await tester.pump();
      expect(find.byType(CellPanel), findsNothing);
      expect(session.edits, isEmpty);
      expect(find.text('Tap what you want to change.'), findsOneWidget);

      await openCell(tester, 1, 5);
      expect(typed(tester), '25%');
      // Another cell takes over; nothing was changed.
      await openCell(tester, 1, 2);
      expect(typed(tester), '10');
      expect(session.edits, isEmpty);

      await change(tester, session, '20');
      expect(find.byType(CellPanel), findsNothing);
      expect(sheet(tester).cellAt(1, 2)!.rawValue, '20');
      expect(sheet(tester).cellAt(1, 3)!.rawValue, '30');

      // Undo and redo.
      await tester.tap(find.byIcon(Icons.undo_rounded));
      await settle(tester, session);
      expect(sheet(tester).cellAt(1, 3)!.rawValue, '15');
      await tester.tap(find.byIcon(Icons.redo_rounded));
      await settle(tester, session);
      expect(sheet(tester).cellAt(1, 3)!.rawValue, '30');
    });

    testWidgets('takes the changed cell when another one is tapped',
        (tester) async {
      await open(
        tester,
        environment.addFile('a.csv', utf8.encode('a,b\nc,d\n')),
      );
      final session = await startEditing(tester);
      await openCell(tester, 0, 0);
      await tester.enterText(input(), 'new');
      await openCell(tester, 1, 1);
      expect(typed(tester), 'd');
      await tester.enterText(input(), 'last');
      await tester.pump();
      // Save with an open panel.
      await save(tester, session);
      expect(
        File(session.saved!.file.path).readAsStringSync(),
        'new,b\nc,last\n',
      );
    });

    testWidgets('keeps the place and the sheet', (tester) async {
      final file = environment.addFile('book.xlsx', book);
      await open(tester, file, size: const Size(900, 720));
      final session = await startEditing(tester);
      await tester.tap(find.text('My Plan'));
      await settle(tester, session);
      await tester.pumpUntilFound(find.text('North'));
      await openCell(tester, 4, 1);
      expect(typed(tester), '7');
      await change(tester, session, '8');
      expect(sheet(tester).name, 'My Plan');
      expect(sheet(tester).cellAt(4, 1)!.rawValue, '8');
      expect((session.edits.single as SetCell).sheet, 1);

      final rows = [for (var i = 0; i < 200; i++) 'row $i,$i'].join('\n');
      router.go('/');
      await tester.pumpAndSettle();
      await open(tester, environment.addFile('b.csv', utf8.encode(rows)));
      final other = await startEditing(tester);
      final grid =
          tester.widget<SpreadsheetGrid>(find.byType(SpreadsheetGrid));
      final position = grid.verticalScrollController!.position;
      position.jumpTo(3000);
      await tester.pump();
      await tester.tap(find.text('row 95'));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpUntilFound(input());
      await change(tester, other, 'changed');
      expect(find.text('changed'), findsOneWidget);
      expect(position.pixels, 3000);
    });

    testWidgets('edits the first cell of a merged area', (tester) async {
      await open(
        tester,
        environment.addFile('book.xlsx', book),
        size: const Size(1100, 720),
      );
      final session = await startEditing(tester);
      await openCell(tester, 4, 8);
      expect(typed(tester), 'Notes');
      await change(tester, session, 'Changed');
      final edit = session.edits.single as SetCell;
      expect((edit.row, edit.column, edit.input), (3, 7, 'Changed'));
    });

    testWidgets('reaches an empty cell under a long text', (tester) async {
      await open(
        tester,
        environment.addFile(
          'a.csv',
          utf8.encode(
            'a,b,c\n${'A long text that continues over the next cells ' * 2},,\n',
          ),
        ),
        size: const Size(900, 720),
      );
      expect(sheet(tester).overflows, isNotEmpty);
      final session = await startEditing(tester);
      await openCell(tester, 1, 1);
      expect(typed(tester), '');
      await change(tester, session, 'x');
      final edit = session.edits.single as SetCell;
      expect((edit.row, edit.column), (1, 1));
      expect(find.text('x'), findsOneWidget);
    });

    testWidgets('adds, removes and clears rows', (tester) async {
      await open(
        tester,
        environment.addFile('a.csv', utf8.encode('a,b\nc,d\ne,f\n')),
      );
      var session = await startEditing(tester);
      await tester.tap(find.text('2'));
      await tester.pumpAndSettle();
      expect(find.text('Clear row'), findsNothing);
      await tester.tap(find.text('Add row').last);
      await settle(tester, session);
      expect(sheet(tester).rowCount, 4);
      expect(sheet(tester).cellAt(3, 0)!.rawValue, 'e');

      await tester.tap(find.text('1'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete row'));
      await settle(tester, session);
      expect(sheet(tester).cellAt(0, 0)!.rawValue, 'c');

      await tester.tap(find.text('Add row'));
      await settle(tester, session);
      expect(session.edits, hasLength(3));
      expect((session.edits.last as InsertRow).row, 3);

      router.go('/');
      await tester.pumpAndSettle();
      await open(
        tester,
        environment.addFile('book.xlsx', book),
        size: const Size(900, 720),
      );
      session = await startEditing(tester);
      await tester.tap(find.text('2'));
      await tester.pumpAndSettle();
      expect(find.text('Delete row'), findsNothing);
      await tester.tap(find.text('Clear row'));
      await settle(tester, session);
      expect(sheet(tester).cellAt(1, 0), isNull);
      expect(sheet(tester).cellAt(2, 0)!.rawValue, 'Paper');

      await tester.tap(find.text('Add row'));
      await settle(tester, session);
      expect((session.edits.last as InsertRow).row, 5);
      expect(sheet(tester).rowCount, 6);
    });

    testWidgets('says which cells are locked or not calculated',
        (tester) async {
      await open(
        tester,
        environment.addFile('book.xlsx', book),
        size: const Size(1100, 720),
      );
      final session = await startEditing(tester);
      // VLOOKUP in H1 reads D3.
      await openCell(tester, 2, 1);
      await change(tester, session, '5');
      final grid =
          tester.widget<SpreadsheetGrid>(find.byType(SpreadsheetGrid));
      expect(grid.staleCells, contains(const CellCoordinate(0, 7)));
      expect(find.byKey(const ValueKey('stale-0-7')), findsOneWidget);
      await openCell(tester, 0, 7);
      expect(
        find.text('Updates when you open the copy in Excel or Google Sheets.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Cancel'));
      await tester.pump();

      await tester.tap(find.text('My Plan'));
      await settle(tester, session);
      await tester.pumpUntilFound(find.text('North'));
      await tapCell(tester, 3, 0); // the name of a table column
      expect(find.text("This part can't be edited here."), findsOneWidget);
      expect(find.byType(CellPanel), findsNothing);
    });

    testWidgets('keeps a formula with a mistake in the panel', (tester) async {
      await open(
        tester,
        environment.addFile('book.xlsx', book),
        size: const Size(900, 720),
      );
      final session = await startEditing(tester);
      await openCell(tester, 1, 3);
      expect(session.openInput!(), isNull);
      await tester.enterText(input(), '7');
      expect((session.openInput!() as SetCell).input, '7');
      await tester.enterText(input(), '=SUM(B2');
      expect(session.openInput!(), isNull, reason: 'for the draft');
      await tester.tap(find.text('Done'));
      await tester.pump();
      expect(find.text('This formula has a mistake.'), findsOneWidget);
      expect(typed(tester), '=SUM(B2');
      expect(session.edits, isEmpty);

      // Neither Save nor Back goes on without it.
      await tester.tap(find.text('Save'));
      await tester.pump(const Duration(seconds: 1));
      expect(session.isBusy, isFalse);
      expect(session.saved, isNull);
      await tester.binding.handlePopRoute();
      await tester.pump(const Duration(seconds: 1));
      expect(typed(tester), '=SUM(B2');
      expect(find.byType(EditTopBar), findsOneWidget);

      await tester.enterText(input(), '=Nowhere!B2');
      await tester.tap(find.text('Done'));
      await settle(tester, session);
      expect(find.text('This formula has a mistake.'), findsOneWidget);
      expect(session.edits, isEmpty);
      expect(sheet(tester).cellAt(1, 3)!.rawValue, '15');

      // In a text table it is a text like any other.
      router.go('/');
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await open(tester, environment.addFile('a.csv', utf8.encode('a,b\n')));
      final csv = await startEditing(tester);
      await openCell(tester, 0, 0);
      await change(tester, csv, '=SUM(');
      expect((csv.edits.single as SetCell).input, '=SUM(');
    });

    testWidgets('writes numbers in the way of the language', (tester) async {
      await open(
        tester,
        environment.addFile('book.xlsx', book),
        locale: const Locale('de'),
        size: const Size(900, 720),
      );
      final session = await startEditing(tester);
      await openCell(tester, 1, 1);
      expect(typed(tester), '1,5');
      await tester.enterText(input(), '2,5');
      await tester.pump();
      await tester.tap(find.text('Fertig'));
      await settle(tester, session);
      expect((session.edits.single as SetCell).input, '2.5');
      expect(sheet(tester).cellAt(1, 3)!.rawValue, '25');
    });

    testWidgets('fits above the keyboard and shows the cell', (tester) async {
      final rows = [
        for (var i = 0; i < 60; i++) 'row $i,${'word ' * 4}$i',
      ].join('\n');
      for (final (locale, size) in [
        (const Locale('de'), const Size(360, 640)),
        (const Locale('ar'), const Size(360, 640)),
        (const Locale('hi'), const Size(720, 360)),
      ]) {
        await open(
          tester,
          environment.addFile('${locale.languageCode}.csv', utf8.encode(rows)),
          locale: locale,
          size: size,
          textScale: 1.3,
        );
        await startEditing(tester);
        final grid =
            tester.widget<SpreadsheetGrid>(find.byType(SpreadsheetGrid));
        final data = grid.sheet;
        // The lowest row on the screen.
        final box = tester.getRect(find.byType(SpreadsheetGrid));
        await tester.tapAt(Offset(48 * 1.3 + 20, box.bottom - 12));
        await tester.pump(const Duration(milliseconds: 400));
        await tester.pumpUntilFound(input());
        tester.view.viewInsets =
            FakeViewPadding(bottom: size.height * 0.45);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        await tester.pump(const Duration(milliseconds: 400));
        expect(tester.takeException(), isNull, reason: '$locale');

        final panel = tester.getRect(find.byType(CellPanel));
        expect(panel.bottom, lessThanOrEqualTo(size.height * 0.55 + 1));
        final row = tester
            .widget<SpreadsheetGrid>(find.byType(SpreadsheetGrid))
            .selection
            .selectedRow!;
        final cell = tester.getRect(find.text(
          data.cellAt(row, 0)!.rawValue,
        ).first);
        expect(cell.bottom, lessThanOrEqualTo(panel.top + 1),
            reason: '$locale');
        tester.view.resetViewInsets();
        router.go('/');
        await tester.pumpAndSettle();
        await tester.pump(const Duration(seconds: 5));
      }
    });

    testWidgets('with too many columns says so instead', (tester) async {
      await open(
        tester,
        environment.addFile('a.csv', utf8.encode('${'x,' * 120}x\n')),
      );
      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester
          .pumpUntilFound(find.text('This file is too large to edit here.'));
      expect(find.byType(EditTopBar), findsNothing);
    });

    testWidgets('goes back to the file after Discard', (tester) async {
      await open(
        tester,
        environment.addFile('book.xlsx', book),
        size: const Size(900, 720),
      );
      final session = await startEditing(tester);
      await openCell(tester, 1, 2);
      await change(tester, session, '20');
      await tester.binding.handlePopRoute();
      await tester.pumpUntilFound(find.text('Discard'));
      await tester.tap(find.text('Discard'));
      await pumpUntil(
        tester,
        () =>
            find.byType(EditTopBar).evaluate().isEmpty &&
            sheet(tester).cellAt(1, 2)!.rawValue == '10',
      );
    });
  });

  testWidgets('Back in a file from another app asks before going home',
      (tester) async {
    await open(
      tester,
      environment.addFile('a.txt', utf8.encode('one')),
      fromFiles: false,
    );
    await startEditing(tester);
    await tester.enterText(find.byType(TextField), 'two');
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pumpUntilFound(find.text('Save your changes?'));
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.byType(EditTopBar), findsOneWidget);
    expect(find.text('Files'), findsNothing);
  });

  test('old and other formats have no Edit button', () {
    for (final extension in ['xls', 'ods', 'doc', 'ppt', 'rtf', 'odt', 'odp']) {
      expect(canEditFormat(extension), isFalse, reason: extension);
    }
  });
}
