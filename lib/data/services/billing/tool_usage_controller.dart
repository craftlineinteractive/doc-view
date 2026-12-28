import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Immutable state representing the user's monthly free tool quota.
@immutable
class ToolUsageState {
  const ToolUsageState({
    required this.monthKey,
    this.usedCount = 0,
    this.monthlyLimit = ToolUsageController.defaultMonthlyFreeLimit,
    this.isLoaded = false,
  });

  /// Calendar month identifier in `YYYY-MM` format.
  final String monthKey;

  /// Number of free tool operations consumed during [monthKey].
  final int usedCount;

  /// Maximum free tool operations allowed per month for non-premium users.
  final int monthlyLimit;

  /// Whether persisted usage has finished loading from SharedPreferences.
  final bool isLoaded;

  int get remainingCount => (monthlyLimit - usedCount).clamp(0, monthlyLimit);

  bool get isLimitReached => usedCount >= monthlyLimit;

  ToolUsageState copyWith({
    String? monthKey,
    int? usedCount,
    int? monthlyLimit,
    bool? isLoaded,
  }) {
    return ToolUsageState(
      monthKey: monthKey ?? this.monthKey,
      usedCount: usedCount ?? this.usedCount,
      monthlyLimit: monthlyLimit ?? this.monthlyLimit,
      isLoaded: isLoaded ?? this.isLoaded,
    );
  }
}

/// Manages monthly free usage quota across tools with automatic calendar-month reset.
///
/// - Every tool is free to use up to [defaultMonthlyFreeLimit] operations per month.
/// - When the user upgrades to Doc View Premium, all tools become 100% unlimited.
class ToolUsageController extends ValueNotifier<ToolUsageState> {
  ToolUsageController({
    this.prefs,
    DateTime Function()? nowProvider,
    this.monthlyLimit = defaultMonthlyFreeLimit,
  })  : _nowProvider = nowProvider ?? DateTime.now,
        super(ToolUsageState(
          monthKey: formatMonthKey((nowProvider ?? DateTime.now)()),
          monthlyLimit: monthlyLimit,
        )) {
    _init();
  }

  /// Monthly free tool operations allowed across tools before requiring Premium.
  static const int defaultMonthlyFreeLimit = 30;

  static const String prefKeyUsageMonth = 'tool_usage_month';
  static const String prefKeyUsageCount = 'tool_usage_count';

  final int monthlyLimit;
  final DateTime Function() _nowProvider;
  SharedPreferences? prefs;
  bool _isDisposed = false;
  Future<void>? _initFuture;

  final StreamController<ToolUsageState> _streamController =
      StreamController<ToolUsageState>.broadcast();

  /// Stream emitting usage state updates for reactive UI bindings.
  Stream<ToolUsageState> get stateStream async* {
    yield value;
    yield* _streamController.stream;
  }

  ToolUsageState get state => value;
  set state(ToolUsageState next) {
    if (_isDisposed) return;
    value = next;
    if (!_streamController.isClosed) {
      _streamController.add(next);
    }
  }

  /// Formats a [DateTime] into a canonical `YYYY-MM` key.
  static String formatMonthKey(DateTime dt) {
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}';
  }

  Future<void> _init() {
    return _initFuture ??= _loadFromPrefs();
  }

  /// Ensures initial persisted state has been loaded and rollover checked.
  Future<void> ensureLoaded() async {
    await _init();
    _syncMonthIfChanged();
  }

  Future<void> _loadFromPrefs() async {
    try {
      prefs ??= await SharedPreferences.getInstance();
      final currentMonth = formatMonthKey(_nowProvider());
      final savedMonth = prefs?.getString(prefKeyUsageMonth);
      final savedCount = prefs?.getInt(prefKeyUsageCount) ?? 0;

      if (savedMonth != currentMonth) {
        await prefs?.setString(prefKeyUsageMonth, currentMonth);
        await prefs?.setInt(prefKeyUsageCount, 0);
        state = ToolUsageState(
          monthKey: currentMonth,
          usedCount: 0,
          monthlyLimit: monthlyLimit,
          isLoaded: true,
        );
      } else {
        state = ToolUsageState(
          monthKey: currentMonth,
          usedCount: savedCount.clamp(0, monthlyLimit * 10),
          monthlyLimit: monthlyLimit,
          isLoaded: true,
        );
      }
    } catch (_) {
      state = state.copyWith(isLoaded: true);
    }
  }

  void _syncMonthIfChanged() {
    final currentMonth = formatMonthKey(_nowProvider());
    if (state.monthKey != currentMonth) {
      state = ToolUsageState(
        monthKey: currentMonth,
        usedCount: 0,
        monthlyLimit: monthlyLimit,
        isLoaded: state.isLoaded,
      );
      prefs?.setString(prefKeyUsageMonth, currentMonth);
      prefs?.setInt(prefKeyUsageCount, 0);
    }
  }

  /// Returns whether a user can perform a tool operation right now.
  ///
  /// Always returns `true` when [isPremium] is true OR [locksActive] is false.
  bool canUseTool({
    required bool isPremium,
    required bool locksActive,
  }) {
    _syncMonthIfChanged();
    if (isPremium || !locksActive) return true;
    return !state.isLimitReached;
  }

  /// Records one tool operation for the current month.
  ///
  /// Does not increment if [isPremium] is true.
  Future<void> recordUse({
    required bool isPremium,
    bool locksActive = true,
  }) async {
    await ensureLoaded();
    if (isPremium || !locksActive) return;

    final currentMonth = formatMonthKey(_nowProvider());
    final nextCount = (state.monthKey == currentMonth ? state.usedCount : 0) + 1;

    state = state.copyWith(
      monthKey: currentMonth,
      usedCount: nextCount,
      isLoaded: true,
    );

    await prefs?.setString(prefKeyUsageMonth, currentMonth);
    await prefs?.setInt(prefKeyUsageCount, nextCount);
  }

  @visibleForTesting
  void setSimulatedUsageForTesting({
    required int usedCount,
    String? monthKey,
  }) {
    state = state.copyWith(
      monthKey: monthKey ?? formatMonthKey(_nowProvider()),
      usedCount: usedCount,
      isLoaded: true,
    );
  }

  @override
  void dispose() {
    _isDisposed = true;
    _streamController.close();
    super.dispose();
  }
}
