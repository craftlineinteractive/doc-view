import 'dart:convert';
import 'dart:io';

import 'package:docview/core/theme/app_theme.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/services/billing/billing_providers.dart';
import 'package:docview/data/services/billing/tool_usage_controller.dart';
import 'package:docview/features/viewer/edit/edit_flow.dart';
import 'package:docview/features/viewer/edit/edit_session_controller.dart';
import 'package:docview/features/viewer/edit/edit_top_bar.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/edit_environment.dart';
import '../../../helpers/real_async.dart';

/// A viewer without a document: it shows what the session holds.
class _Viewer extends ConsumerStatefulWidget {
  const _Viewer(this.file);

  final DocFile file;

  @override
  ConsumerState<_Viewer> createState() => _ViewerState();
}

class _ViewerState extends ConsumerState<_Viewer> {
  EditSessionController? session;

  @override
  Widget build(BuildContext context) => EditScope(
        session: session,
        onEnded: () => setState(() => session = null),
        child: Scaffold(
          body: Column(
            children: [
              if (session case final session?) EditTopBar(session: session),
              Text('Viewing ${widget.file.name}'),
              TextButton(
                onPressed: () async {
                  final started =
                      await startEditing(context, ref, widget.file);
                  if (mounted) setState(() => session = started);
                },
                child: const Text('Start'),
              ),
            ],
          ),
        ),
      );
}

void main() {
  late EditEnvironment environment;
  late DocFile file;
  late ToolUsageController usage;
  late GoRouter router;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    environment = EditEnvironment();
    file = environment.addFile('list.csv', utf8.encode('a,b\n'));
    usage = ToolUsageController(prefs: await SharedPreferences.getInstance());
    await usage.ensureLoaded();
  });

  Future<_ViewerState> open(
    WidgetTester tester, {
    DocFile? of,
    bool isPremium = false,
    Locale locale = const Locale('en'),
  }) async {
    router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('Files')),
        ),
        GoRoute(
          path: '/viewer',
          builder: (_, state) => _Viewer(state.extra! as DocFile),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        for (final o in environment.overrides) o,
        isPremiumProvider.overrideWithValue(isPremium),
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
    router.push('/viewer', extra: of ?? file);
    await tester.pumpAndSettle();
    return tester.state<_ViewerState>(find.byType(_Viewer));
  }

  Future<EditSessionController> start(
    WidgetTester tester,
    _ViewerState viewer, {
    String input = 'x',
  }) async {
    await tester.tap(find.text('Start'));
    await pumpUntil(tester, () => viewer.session != null);
    final session = viewer.session!;
    await tester.runAsync(
      () => session.add(SetCell(sheet: 0, row: 0, column: 0, input: input)),
    );
    await tester.pump();
    return session;
  }

  Future<void> goBack(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
  }

  testWidgets('Save keeps the editor open and counts once', (tester) async {
    final session = await start(tester, await open(tester));
    await tester.tap(find.text('Save'));
    await tester.pumpUntilFound(find.text('Saved as list (edited).csv'));
    expect(find.byType(EditTopBar), findsOneWidget);
    await pumpUntil(tester, () => usage.state.usedCount == 1);

    await tester.runAsync(() => session
        .add(const SetCell(sheet: 0, row: 0, column: 1, input: 'y')));
    await tester.pump();
    await tester.tap(find.text('Save'));
    await pumpUntil(tester, () => !session.hasUnsavedChanges);
    await tester.pump(const Duration(seconds: 1));
    expect(usage.state.usedCount, 1);
    expect(environment.created.listSync(), hasLength(1));
  });

  testWidgets('Premium does not use up free uses', (tester) async {
    final session =
        await start(tester, await open(tester, isPremium: true));
    await tester.tap(find.text('Save'));
    await pumpUntil(tester, () => session.saved != null);
    await tester.pump(const Duration(seconds: 1));
    expect(usage.state.usedCount, 0);
  });

  testWidgets('without free uses the limit is shown instead', (tester) async {
    usage.state = ToolUsageState(
      monthKey: usage.state.monthKey,
      usedCount: usage.monthlyLimit,
      monthlyLimit: usage.monthlyLimit,
    );
    final viewer = await open(tester);
    await tester.tap(find.text('Start'));
    await tester.pumpUntilFound(find.byKey(const Key('monthly_limit_sheet')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('monthly_limit_dismiss_btn')));
    await tester.pumpAndSettle();
    expect(viewer.session, isNull);
  });

  testWidgets('a session can be saved after another tool took the last use',
      (tester) async {
    final session = await start(tester, await open(tester));
    usage.state = ToolUsageState(
      monthKey: usage.state.monthKey,
      usedCount: usage.monthlyLimit,
      monthlyLimit: usage.monthlyLimit,
    );
    await tester.tap(find.text('Save'));
    await pumpUntil(tester, () => session.saved != null);
  });

  testWidgets('a save that fails says so and keeps the changes',
      (tester) async {
    final session = await start(tester, await open(tester));
    environment.created.deleteSync();
    File(environment.created.path).writeAsStringSync('');
    await tester.tap(find.text('Save'));
    await tester.pumpUntilFound(
      find.text("The copy couldn't be saved. Your changes are still here."),
    );
    expect(session.edits, hasLength(1));
    expect(session.hasUnsavedChanges, isTrue);
    expect(usage.state.usedCount, 0);
  });

  testWidgets('leaving without changes just ends editing', (tester) async {
    final viewer = await open(tester);
    await tester.tap(find.text('Start'));
    await pumpUntil(tester, () => viewer.session != null);
    await goBack(tester);
    expect(viewer.session, isNull);
    expect(find.text('Viewing list.csv'), findsOneWidget);
    await goBack(tester);
    expect(find.text('Files'), findsOneWidget);
  });

  testWidgets('leaving with changes: keep editing, then discard',
      (tester) async {
    final viewer = await open(tester);
    await start(tester, viewer);
    await goBack(tester);
    expect(find.text('Save your changes?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(viewer.session, isNotNull);

    // The back button of the bar asks the same.
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await pumpUntil(tester, () => viewer.session == null);
    await tester.pumpAndSettle();
    expect(find.text('Viewing list.csv'), findsOneWidget);
    expect(environment.created.listSync(), isEmpty);
    await tester.runAsync(() async {
      expect(await environment.drafts.load(file.path), isNull);
    });
  });

  testWidgets('leaving with Save opens the copy in place of the original',
      (tester) async {
    await start(tester, await open(tester));
    await goBack(tester);
    await tester.tap(find.descendant(
      of: find.byType(Dialog),
      matching: find.text('Save'),
    ));
    await tester.pumpUntilFound(find.text('Viewing list (edited).csv'));
    await tester.pumpAndSettle();
    expect(find.text('Viewing list.csv'), findsNothing);
    await goBack(tester);
    expect(find.text('Files'), findsOneWidget);
  });

  testWidgets('leaving after a save opens the copy without a question',
      (tester) async {
    final session = await start(tester, await open(tester));
    await tester.tap(find.text('Save'));
    await pumpUntil(tester, () => session.saved != null && !session.isBusy);
    await goBack(tester);
    expect(find.byType(Dialog), findsNothing);
    expect(find.text('Viewing list (edited).csv'), findsOneWidget);
  });

  testWidgets('unsaved changes of an earlier time are offered once',
      (tester) async {
    const edits = [SetCell(sheet: 0, row: 0, column: 0, input: 'old')];
    await tester.runAsync(() => environment.drafts.save(file.path, edits));
    final viewer = await open(tester);
    await tester.tap(find.text('Start'));
    await tester.pumpUntilFound(find.text('Continue your last changes?'));
    await tester.tap(find.text('Continue'));
    await pumpUntil(tester, () => viewer.session != null);
    expect(utf8.decode(viewer.session!.bytes), 'old,b\n');
    expect(viewer.session!.hasUnsavedChanges, isTrue);
  });

  testWidgets('unsaved changes of an earlier time can be discarded',
      (tester) async {
    const edits = [SetCell(sheet: 0, row: 0, column: 0, input: 'old')];
    await tester.runAsync(() => environment.drafts.save(file.path, edits));
    final viewer = await open(tester);
    await tester.tap(find.text('Start'));
    await tester.pumpUntilFound(find.text('Continue your last changes?'));
    await tester.tap(find.text('Discard'));
    await pumpUntil(tester, () => viewer.session != null);
    expect(viewer.session!.edits, isEmpty);
    await tester.runAsync(() async {
      expect(await environment.drafts.load(file.path), isNull);
    });
  });

  for (final (name, bytes, message) in [
    (
      'large.txt',
      List.filled(1100000, 65),
      'This file is too large to edit here.',
    ),
    ('broken.docx', utf8.encode('no'), "This file can't be edited here."),
    (
      'locked.xlsx',
      [0xD0, 0xCF, 0x11, 0xE0, 0xA1, 0xB1, 0x1A, 0xE1, ...List.filled(600, 0)],
      "Files with a password can't be edited here.",
    ),
  ]) {
    testWidgets('$name is refused with a reason', (tester) async {
      final viewer =
          await open(tester, of: environment.addFile(name, bytes));
      await tester.tap(find.text('Start'));
      await tester.pumpUntilFound(find.text(message));
      expect(viewer.session, isNull);
    });
  }

  for (final locale in [const Locale('de'), const Locale('ar')]) {
    testWidgets('the bar and the question fit a small phone in $locale',
        (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await start(tester, await open(tester, locale: locale));
      await goBack(tester);
      expect(find.byType(Dialog), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
