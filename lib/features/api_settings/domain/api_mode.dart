import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controls whether the app reads/writes against the local Mock API
/// or the live Laravel REST API. Defaults to [ApiMode.mock].
enum ApiMode { mock, real }

abstract interface class ApiModeStorage {
  ApiMode loadMode();
  Future<void> saveMode(ApiMode mode);
}

/// Overridden in main() with the SharedPreferences-backed implementation.
final apiModeStorageProvider = Provider<ApiModeStorage>((ref) {
  throw UnimplementedError('apiModeStorageProvider must be overridden');
});
