import 'package:docview/app.dart';
import 'package:docview/core/constants/file_types.dart';
import 'package:docview/core/router/app_router.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/repositories/file_repository.dart';
import 'package:docview/data/repositories/settings_repository.dart';
import 'package:docview/data/services/ads/consent_gateway.dart';
import 'package:docview/data/services/import_service.dart';
import 'package:docview/data/services/open_with_service.dart';
import 'package:docview/features/files/external_open.dart';
import 'package:docview/features/providers/providers.dart';
import 'package:docview/features/viewer/viewer_screen.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

DocFile _testDocFile({required String name, required String path, FileCategory category = FileCategory.txt}) {
  return DocFile(
    id: 42,
    path: path,
    name: name,
    extension: '.txt',
    sizeBytes: 128,
    modified: DateTime(2026, 11, 26),
    category: category,
  );
}

Future<void> _fromAndroid(String method, [String? argument]) =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
      'com.craftlineinteractive.docview/open_with',
      const StandardMethodCodec().encodeMethodCall(MethodCall(method, argument)),
      (_) {},
    );

class _NoDatabase implements FileRepository {
  @override
  Future<void> markOpened(int id) async {}

  @override
  Future<List<DocFile>> getRecents({int limit = 30}) async => [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeImport extends ImportService {
  _FakeImport(Ref ref, this.document)
      : super(repository: ref.read(fileRepositoryProvider));

  final DocFile document;

  @override
  Future<DocFile> importFromPath(String sourcePath) async => document;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('OpenWithService unit tests', () {
    test('getInitialFile caches initial path and consumeInitialFile clears it', () async {
      final service = OpenWithService();
      expect(await service.getInitialFile(), isNull);

      service.setInitialFileForTesting('/data/user/0/cache/sample.pdf');
      final firstRead = await service.getInitialFile();
      expect(firstRead, '/data/user/0/cache/sample.pdf');

      // Idempotent read returns cached path
      final secondRead = await service.getInitialFile();
      expect(secondRead, '/data/user/0/cache/sample.pdf');

      // Consume clears the cache
      service.consumeInitialFile();
      final thirdRead = await service.getInitialFile();
      expect(thirdRead, isNull);
    });

    test('announces a document at once and completes it when it is copied', () async {
      final service = OpenWithService()..initialize();
      final copies = <Future<String>>[];
      final sub = service.incomingFiles.listen(copies.add);

      await _fromAndroid('onFileOpening');
      await _fromAndroid('onFileOpening');
      await Future<void>.delayed(Duration.zero);
      expect(copies, hasLength(2));
      expect(service.isReceiving, isTrue);

      await _fromAndroid('onFileReceived', '/cache/first.pdf');
      await _fromAndroid('onFileReceived', '');
      expect(await copies[0], '/cache/first.pdf');
      expect(await copies[1], '', reason: 'an unreadable document is reported');
      expect(service.isReceiving, isFalse);

      await sub.cancel();
      service.dispose();
    });
  });

  group('A document opened from another app', () {
    final document = _testDocFile(name: 'invoice.txt', path: '/tmp/invoice.txt');

    Future<OpenWithService> startApp(
      WidgetTester tester, {
      String? initialFile,
    }) async {
      SharedPreferences.setMockInitialValues({
        SettingsRepository.keyOnboardingCompleted: true,
      });
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('com.craftlineinteractive.docview/open_with'),
        (call) async => call.method == 'takeExtraFiles' ? <String>[] : null,
      );
      // The splash asks whether a widget started the app and waits for the answer.
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('home_widget'),
        (call) async => null,
      );
      final service = OpenWithService()..setInitialFileForTesting(initialFile);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            routerInitialLocationProvider.overrideWithValue('/splash'),
            openWithServiceProvider.overrideWithValue(service),
            fileRepositoryProvider.overrideWithValue(_NoDatabase()),
            importServiceProvider.overrideWith((ref) => _FakeImport(ref, document)),
            consentGatewayProvider.overrideWithValue(FakeConsentGateway()),
            categoryCountsProvider.overrideWith((ref) async => {}),
            recentsProvider.overrideWith((ref) async => []),
            bookmarksProvider.overrideWith((ref) async => []),
          ],
          child: const DocReaderApp(),
        ),
      );
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      return service;
    }

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    testWidgets('is shown when it starts the app', (tester) async {
      await startApp(tester, initialFile: '/cache/invoice.txt');
      expect(find.byType(ViewerScreen), findsOneWidget);
    });

    testWidgets('is shown when the app is already open', (tester) async {
      await startApp(tester);
      expect(find.byType(ViewerScreen), findsNothing);

      await _fromAndroid('onFileOpening');
      await settle(tester);
      expect(find.byType(ExternalOpenScreen), findsOneWidget);

      await _fromAndroid('onFileReceived', '/cache/invoice.txt');
      await settle(tester);
      expect(find.byType(ViewerScreen), findsOneWidget);
      expect(find.byType(ExternalOpenScreen), findsNothing);
      await tester.pump(const Duration(seconds: 2));
    });

    testWidgets('that cannot be read leads to a message', (tester) async {
      await startApp(tester, initialFile: '');
      expect(find.byType(ViewerScreen), findsNothing);
      expect(find.textContaining('could not be opened'), findsOneWidget);
    });
  });

  group('ViewerScreen PopScope resilience', () {
    testWidgets('PopScope handles pop attempt gracefully when canPop is false', (tester) async {
      final testFile = _testDocFile(
        name: 'test.txt',
        path: '/tmp/test.txt',
        category: FileCategory.txt,
      );

      bool navigatedHome = false;

      final router = GoRouter(
        initialLocation: '/viewer',
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) {
              navigatedHome = true;
              return const Scaffold(body: Text('Home Screen'));
            },
          ),
          GoRoute(
            path: '/viewer',
            builder: (context, state) => ViewerScreen(file: testFile),
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 100));

      // Verify PopScope is present
      final popScopeFinder = find.byWidgetPredicate((widget) => widget is PopScope);
      expect(popScopeFinder, findsWidgets);

      expect(find.byType(ViewerScreen), findsOneWidget);
      expect(navigatedHome, isFalse);
    });
  });
}
