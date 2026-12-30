import 'package:connectivity_plus/connectivity_plus.dart';

import 'connectivity_service.dart';

/// [ConnectivityService] basé sur le package `connectivity_plus`.
class ConnectivityPlusService implements ConnectivityService {
  ConnectivityPlusService(this._connectivity);

  final Connectivity _connectivity;

  @override
  Future<bool> isOnline() async =>
      _hasNetwork(await _connectivity.checkConnectivity());

  @override
  Stream<bool> watchIsOnline() => _statusChanges().distinct();

  Stream<bool> _statusChanges() async* {
    yield await isOnline();
    yield* _connectivity.onConnectivityChanged.map(_hasNetwork);
  }

  /// L'appareil peut avoir plusieurs connexions à la fois (Wi-Fi + VPN).
  static bool _hasNetwork(List<ConnectivityResult> results) =>
      results.any((result) => result != ConnectivityResult.none);
}
