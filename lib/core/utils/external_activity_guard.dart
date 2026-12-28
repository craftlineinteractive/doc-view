import 'dart:async';

/// Keeps App Open ads away when the user comes back from something the app
/// itself opened (camera, file picker, printer, share sheet, browser, an ad).
class ExternalActivityGuard {
  ExternalActivityGuard._();

  static int _running = 0;
  static int _round = 0;
  static bool _manual = false;
  static bool _skipNextReturn = false;

  /// Returns true if an external activity is currently active or recently dismissed.
  static bool get isInExternalActivity => _manual || _running > 0;

  /// Sets the external activity flag directly. False also ends all running guards.
  static void setInExternalActivity(bool value) {
    _manual = value;
    if (value) return;
    _running = 0;
    _round++;
    _skipNextReturn = false;
  }

  /// Runs [action] under the guard and holds the guard for 1.5 seconds after
  /// completion so that Android lifecycle resume events do not trigger App Open ads.
  /// Guards may overlap; the last one to end lifts the protection.
  static Future<T> guard<T>(Future<T> Function() action) async {
    final round = _round;
    _running++;
    try {
      return await action();
    } finally {
      Timer(const Duration(milliseconds: 1500), () {
        if (round == _round) _running--;
      });
    }
  }

  /// For actions that finish at once while the user is still away, such as
  /// opening the browser: the next return to the app shows no App Open ad.
  static Future<T> leave<T>(Future<T> Function() action) {
    skipNextReturn();
    return action();
  }

  static void skipNextReturn() => _skipNextReturn = true;

  /// Whether this return must stay free of ads. Asking clears the flag.
  static bool takeSkippedReturn() {
    final skipped = _skipNextReturn;
    _skipNextReturn = false;
    return skipped;
  }
}
