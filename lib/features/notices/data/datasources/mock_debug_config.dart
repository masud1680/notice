import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/storage/storage_provider.dart';
import '../../domain/entities/mock_debug_state.dart';
import '../providers/notice_data_providers.dart';

/// Holds deterministic one-time debug switches for Mock API testing.
/// Each switch resets back to `false` immediately after being consumed once.
class MockDebugNotifier extends MockDebugController {
  static const String mockReadOverridesKey = 'notice_101_mock_read_overrides';

  @override
  MockDebugState build() {
    return const MockDebugState();
  }

  SharedPreferences get _preferences => ref.read(sharedPreferencesProvider);

  @override
  void setFailNextLoad(bool value) {
    state = state.copyWith(failNextLoad: value);
  }

  @override
  void setFailNextSave(bool value) {
    state = state.copyWith(failNextSave: value);
  }

  @override
  void setEmptyNextLoad(bool value) {
    state = state.copyWith(emptyNextLoad: value);
  }

  bool consumeFailNextLoad() {
    if (!state.failNextLoad) {
      return false;
    }
    state = state.copyWith(failNextLoad: false);
    return true;
  }

  bool consumeFailNextSave() {
    if (!state.failNextSave) {
      return false;
    }
    state = state.copyWith(failNextSave: false);
    return true;
  }

  bool consumeEmptyNextLoad() {
    if (!state.emptyNextLoad) {
      return false;
    }
    state = state.copyWith(emptyNextLoad: false);
    return true;
  }

  @override
  Future<void> resetReadFlags() async {
    await _preferences.remove(mockReadOverridesKey);
    ref.read(mockNoticeAdapterProvider).clearInMemoryOverrides();
  }
}
