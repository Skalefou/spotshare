import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/data/firebase_providers.dart';
import '../domain/social_repositories.dart';
import '../domain/share_service.dart';
import 'firestore_social_repositories.dart';
import 'share_plus_share_service.dart';

part 'social_data_providers.g.dart';

@Riverpod(keepAlive: true)
FavoriteRepository favoriteRepository(Ref ref) =>
    FirestoreFavoriteRepository(ref.watch(firebaseFirestoreProvider));

@Riverpod(keepAlive: true)
CommentRepository commentRepository(Ref ref) =>
    FirestoreCommentRepository(ref.watch(firebaseFirestoreProvider));

@Riverpod(keepAlive: true)
ShareService shareService(Ref ref) => SharePlusShareService(SharePlus.instance);
