import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/firebase_providers.dart';
import '../domain/avatar_storage_repository.dart';
import '../domain/profile_repository.dart';
import 'firebase_avatar_storage_repository.dart';
import 'profile_remote_data_source.dart';
import 'profile_repository_impl.dart';

part 'profile_data_providers.g.dart';

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) => ProfileRepositoryImpl(
      ProfileRemoteDataSource(ref.watch(firebaseFirestoreProvider)),
    );

@Riverpod(keepAlive: true)
AvatarStorageRepository avatarStorageRepository(Ref ref) =>
    FirebaseAvatarStorageRepository(ref.watch(firebaseStorageProvider));
