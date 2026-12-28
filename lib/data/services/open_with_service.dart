import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Platform channel service listening to external "Open with" document requests.
///
/// A path is empty when Android could not read the document.
class OpenWithService {
  static const MethodChannel _channel =
      MethodChannel('com.craftlineinteractive.docview/open_with');

  final StreamController<Future<String>> _fileController =
      StreamController<Future<String>>.broadcast();

  /// Files that Android announced but is still copying, oldest first.
  final List<Completer<String>> _copying = [];

  bool _initialized = false;
  String? _cachedInitialFile;
  bool _checkedInitial = false;

  /// Documents opened from another app while this app is running. The event comes
  /// at once; its future completes with the path when the copy is ready.
  Stream<Future<String>> get incomingFiles => _fileController.stream;

  /// True while a document from another app is being copied.
  bool get isReceiving => _copying.isNotEmpty;

  /// Initializes the method call handler for incoming files.
  void initialize() {
    if (_initialized) return;
    _initialized = true;

    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onFileOpening') {
        final copy = Completer<String>();
        _copying.add(copy);
        _fileController.add(copy.future);
      } else if (call.method == 'onFileReceived') {
        final path = call.arguments as String? ?? '';
        if (_copying.isEmpty) {
          _fileController.add(Future.value(path));
        } else {
          _copying.removeAt(0).complete(path);
        }
      }
    });
  }

  /// Retrieves initial file path that launched the app (cold start), if any.
  Future<String?> getInitialFile() async {
    if (_checkedInitial) return _cachedInitialFile;
    // Splash and the app widget both ask at startup, and the native side hands
    // the path out only once, so they share the same request.
    await (_initialRequest ??= _fetchInitialFile());
    return _cachedInitialFile;
  }

  Future<void>? _initialRequest;

  Future<void> _fetchInitialFile() async {
    try {
      _cachedInitialFile =
          await _channel.invokeMethod<String>('getInitialFile');
    } catch (_) {
      _cachedInitialFile = null;
    }
    _checkedInitial = true;
  }

  /// Whether a document, a widget, the quick panel or a reminder brought the app
  /// to the front since the last question, instead of the user just returning.
  Future<bool> takeOpenedByLink() async {
    try {
      return await _channel.invokeMethod<bool>('takeOpenedByLink') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Files shared together with the opened one. They are imported, not opened.
  Future<List<String>> takeExtraFiles() async {
    try {
      return await _channel.invokeListMethod<String>('takeExtraFiles') ??
          const [];
    } catch (_) {
      return const [];
    }
  }

  /// Consumes the initial file so it won't be reopened repeatedly.
  void consumeInitialFile() {
    _cachedInitialFile = null;
  }

  /// Injects an initial file path for testing purposes.
  @visibleForTesting
  void setInitialFileForTesting(String? path) {
    _checkedInitial = true;
    _cachedInitialFile = path;
  }

  void dispose() {
    _fileController.close();
  }
}
