import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/api_mode.dart';

part 'api_mode_provider.g.dart';

@Riverpod(keepAlive: true)
class ApiModeController extends _$ApiModeController {
  @override
  ApiMode build() {
    final storage = ref.watch(apiModeStorageProvider);
    return storage.loadMode();
  }

  Future<void> setMode(ApiMode mode) async {
    if (state == mode) {
      return;
    }
    state = mode;
    await ref.read(apiModeStorageProvider).saveMode(mode);
  }

  Future<void> toggleUseRealApi(bool useRealApi) {
    return setMode(useRealApi ? ApiMode.real : ApiMode.mock);
  }
}
