import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/connectivity/connectivity_plus_service.dart';

class _MockConnectivity extends Mock implements Connectivity {}

void main() {
  late _MockConnectivity connectivity;
  late ConnectivityPlusService service;

  setUp(() {
    connectivity = _MockConnectivity();
    service = ConnectivityPlusService(connectivity);
  });

  void currentStatus(List<ConnectivityResult> results) => when(
    connectivity.checkConnectivity,
  ).thenAnswer((_) async => results);

  test('is online with any network, even combined with a VPN', () async {
    currentStatus([ConnectivityResult.vpn, ConnectivityResult.mobile]);
    expect(await service.isOnline(), isTrue);
  });

  test('is offline without network', () async {
    currentStatus([ConnectivityResult.none]);
    expect(await service.isOnline(), isFalse);
  });

  test('emits the current status, then only real changes', () async {
    currentStatus([ConnectivityResult.none]);
    when(() => connectivity.onConnectivityChanged).thenAnswer(
      (_) => Stream.fromIterable([
        [ConnectivityResult.none],
        [ConnectivityResult.mobile],
        [ConnectivityResult.wifi], // toujours en ligne : pas réémis
        [ConnectivityResult.none],
      ]),
    );

    expect(await service.watchIsOnline().toList(), [false, true, false]);
  });
}
