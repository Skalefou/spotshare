import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'connectivity_plus_service.dart';
import 'connectivity_service.dart';

part 'connectivity_providers.g.dart';

@Riverpod(keepAlive: true)
ConnectivityService connectivityService(Ref ref) =>
    ConnectivityPlusService(Connectivity());

/// Connexion en temps réel, partagée par toute l'application.
@Riverpod(keepAlive: true)
Stream<bool> isOnline(Ref ref) =>
    ref.watch(connectivityServiceProvider).watchIsOnline();
