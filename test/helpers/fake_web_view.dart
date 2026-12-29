// The platform interfaces come with the plugins; only tests use them directly.
// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_inappwebview_platform_interface/flutter_inappwebview_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

/// Stands for the WebView that draws Word and PowerPoint files. Tests read what
/// the app sent to the page and answer as the page.
class FakeWebView extends InAppWebViewPlatform {
  FakeWebView._();

  /// Use it before the first pump. The page is never drawn: call [pageSends]
  /// with "rendered" to finish loading.
  static FakeWebView install(WidgetTester tester) {
    final fake = FakeWebView._();
    InAppWebViewPlatform.instance = fake;
    // A file that an earlier test has loaded never arrives in the next one.
    rootBundle.clear();
    final cache = Directory.systemTemp.createTempSync('fake_web_view');
    addTearDown(() => cache.deleteSync(recursive: true));
    PathProviderPlatform.instance = _FakePaths(cache.path);
    return fake;
  }

  /// Every message that the page got.
  final messages = <({String type, Map<String, dynamic> payload})>[];
  dynamic Function(List<dynamic> arguments)? _handler;

  bool get isLoaded => _handler != null;

  Iterable<String> get types => messages.map((m) => m.type);

  /// The bytes of the last document that was sent to the page.
  Uint8List get lastDocument {
    final begin = types.toList().lastIndexOf('bytesBegin');
    return Uint8List.fromList([
      for (final message in messages.skip(begin + 1))
        if (message.type == 'bytesChunk')
          ...base64Decode(message.payload['data'] as String),
    ]);
  }

  void pageSends(String type, [Map<String, Object?> payload = const {}]) {
    _handler!([
      jsonEncode({'type': type, 'payload': payload})
    ]);
  }

  /// Prepares the document, which needs real file access, then answers that the
  /// page has drawn it.
  Future<void> load(WidgetTester tester, {List<String> outline = const []}) async {
    for (var i = 0; i < 600 && !isLoaded; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump();
    }
    pageSends('rendered', {'units': 1, 'outline': outline});
    await tester.pump();
  }

  @override
  PlatformInAppWebViewWidget createPlatformInAppWebViewWidget(
    PlatformInAppWebViewWidgetCreationParams params,
  ) =>
      _FakeWidget(params, this);
}

class _FakeWidget extends PlatformInAppWebViewWidget {
  _FakeWidget(super.params, this.fake) : super.implementation();

  final FakeWebView fake;

  @override
  Widget build(BuildContext context) => _FakePage(params, fake);

  @override
  T controllerFromPlatform<T>(PlatformInAppWebViewController controller) =>
      params.controllerFromPlatform!(controller) as T;

  @override
  void dispose() {}
}

class _FakePage extends StatefulWidget {
  const _FakePage(this.params, this.fake);

  final PlatformInAppWebViewWidgetCreationParams params;
  final FakeWebView fake;

  @override
  State<_FakePage> createState() => _FakePageState();
}

class _FakePageState extends State<_FakePage> {
  @override
  void initState() {
    super.initState();
    final controller = _FakeController(widget.fake);
    widget.params.onWebViewCreated!(
      widget.params.controllerFromPlatform!(controller),
    );
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

class _FakeController extends PlatformInAppWebViewController {
  _FakeController(this.fake)
      : super.implementation(
          const PlatformInAppWebViewControllerCreationParams(id: 0),
        );

  final FakeWebView fake;

  @override
  void addJavaScriptHandler({
    required String handlerName,
    required Function callback,
  }) =>
      fake._handler = callback as dynamic Function(List<dynamic>);

  @override
  Future<void> loadUrl({
    required URLRequest urlRequest,
    @Deprecated('') Uri? iosAllowingReadAccessTo,
    WebUri? allowingReadAccessTo,
  }) async {}

  @override
  Future<dynamic> evaluateJavascript({
    required String source,
    ContentWorld? contentWorld,
  }) async {
    final match =
        RegExp(r'^window\.__evrakReceive\((.*)\);$', dotAll: true)
            .firstMatch(source);
    if (match == null) return;
    final encoded = jsonDecode(match[1]!);
    final message = (encoded is String ? jsonDecode(encoded) : encoded)
        as Map<String, dynamic>;
    fake.messages.add((
      type: message['type'] as String,
      payload: (message['payload'] as Map?)?.cast<String, dynamic>() ?? {},
    ));
  }

  @override
  void dispose({bool isKeepAlive = false}) {}
}

class _FakePaths extends PathProviderPlatform {
  _FakePaths(this.path);

  final String path;

  @override
  Future<String?> getApplicationCachePath() async => path;

  @override
  Future<String?> getApplicationSupportPath() async => path;

  @override
  Future<String?> getTemporaryPath() async => path;

  @override
  Future<String?> getApplicationDocumentsPath() async => path;
}
