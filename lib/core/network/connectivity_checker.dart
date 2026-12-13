import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Checks whether the device currently has an active network interface.
/// Used as an Offline Connectivity Gate before fetching notices in both Mock and Real API modes.
class ConnectivityChecker {
  ConnectivityChecker(this._connectivity);

  final Connectivity _connectivity;

  Future<bool> hasConnection() async {
    final results = await _connectivity.checkConnectivity();
    if (results.isEmpty) {
      return false;
    }
    return results.any((result) => result != ConnectivityResult.none);
  }
}

final connectivityCheckerProvider = Provider<ConnectivityChecker>((ref) {
  return ConnectivityChecker(Connectivity());
});
