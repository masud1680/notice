import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'device_identity.dart';

/// Overridden in main() with the initialized SharedPreferences instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

final deviceIdentityProvider = Provider<DeviceIdentity>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return DeviceIdentity(prefs);
});
