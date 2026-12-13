import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'mock_debug_state.freezed.dart';

@freezed
abstract class MockDebugState with _$MockDebugState {
  const factory MockDebugState({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
    @Default(false) bool emptyNextLoad,
  }) = _MockDebugState;
}

abstract class MockDebugController extends Notifier<MockDebugState> {
  void setFailNextLoad(bool value);
  void setFailNextSave(bool value);
  void setEmptyNextLoad(bool value);
  Future<void> resetReadFlags();
}

/// Overridden in main() so Settings UI can control Mock debug flags without importing `data/`.
final mockDebugStateProvider =
    NotifierProvider<MockDebugController, MockDebugState>(
      () =>
          throw UnimplementedError('mockDebugStateProvider must be overridden'),
    );
