import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Generates and persists a stable device UUID so the Laravel backend can
/// remember which notices this device has marked as read.
class DeviceIdentity {
  DeviceIdentity(this._preferences);

  static const String _deviceIdKey = 'notice_101_device_id';
  final SharedPreferences _preferences;

  String getDeviceId() {
    final existing = _preferences.getString(_deviceIdKey);
    if (existing != null && existing.isNotEmpty) {
      return existing;
    }

    final created = const Uuid().v4();
    _preferences.setString(_deviceIdKey, created);
    return created;
  }
}
