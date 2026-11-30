import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/firebase_providers.dart';
import '../domain/spot_repository.dart';
import 'demo_spot_seeder.dart';
import 'spot_remote_data_source.dart';
import 'spot_repository_impl.dart';

part 'spot_data_providers.g.dart';

@Riverpod(keepAlive: true)
SpotRepository spotRepository(Ref ref) => SpotRepositoryImpl(
      SpotRemoteDataSource(ref.watch(firebaseFirestoreProvider)),
    );

/// Outil de développement (mode debug uniquement).
@riverpod
DemoSpotSeeder demoSpotSeeder(Ref ref) =>
    DemoSpotSeeder(ref.watch(firebaseFirestoreProvider));
