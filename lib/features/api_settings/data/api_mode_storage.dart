import 'package:shared_preferences/shared_preferences.dart';

import '../domain/api_mode.dart';

class SharedPrefsApiModeStorage implements ApiModeStorage {
  SharedPrefsApiModeStorage(this._preferences);

  static const String _apiModeKey = 'notice_101_api_mode';
  final SharedPreferences _preferences;

  @override
  ApiMode loadMode() {
    final raw = _preferences.getString(_apiModeKey);
    if (raw == ApiMode.real.name) {
      return ApiMode.real;
    }
    return ApiMode.mock;
  }

  @override
  Future<void> saveMode(ApiMode mode) async {
    await _preferences.setString(_apiModeKey, mode.name);
  }
}
