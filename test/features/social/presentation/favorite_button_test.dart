import 'dart:async';

import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/social/data/social_data_providers.dart';
import 'package:spotshare/features/social/presentation/widgets/favorite_button.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

/// Compte ses propres reconstructions.
class _BuildCounter extends StatelessWidget {
  const _BuildCounter(this.onBuild);

  final VoidCallback onBuild;

  @override
  Widget build(BuildContext context) {
    onBuild();
    return const SizedBox();
  }
}

void main() {
  late MockFavoriteRepository favorites;
  late StreamController<Set<String>> favoriteIds;

  setUp(() {
    favorites = MockFavoriteRepository();
    favoriteIds = StreamController<Set<String>>.broadcast();
    when(() => favorites.watchFavoriteSpotIds(any()))
        .thenAnswer((_) => favoriteIds.stream);
    // Simule le cache Firestore : l'écriture met à jour le flux.
    when(() => favorites.addFavorite(any(), any())).thenAnswer((inv) async {
      favoriteIds.add({inv.positionalArguments[1] as String});
    });
  });

  tearDown(() => favoriteIds.close());

  List<Override> overrides() => [
        authStateProvider.overrideWith((ref) => Stream.value(testUser)),
        favoriteRepositoryProvider.overrideWithValue(favorites),
      ];

  testWidgets('tapping the heart adds the spot to favorites', (tester) async {
    await tester.pumpApp(
      const FavoriteButton(spotId: 'spot-1'),
      overrides: overrides(),
    );
    await tester.pump();
    favoriteIds.add({});
    await tester.pump();
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    await tester.tap(find.byType(FavoriteButton));
    await tester.pumpAndSettle();

    verify(() => favorites.addFavorite('uid-1', 'spot-1')).called(1);
    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });

  testWidgets('liking one spot rebuilds only its own heart', (tester) async {
    var siblingBuilds = 0;
    await tester.pumpApp(
      Column(
        children: [
          const FavoriteButton(spotId: 'spot-1'),
          const FavoriteButton(spotId: 'spot-2'),
          _BuildCounter(() => siblingBuilds++),
        ],
      ),
      overrides: overrides(),
    );
    favoriteIds.add({});
    await tester.pumpAndSettle();
    final buildsBefore = siblingBuilds;

    await tester.tap(find.byType(FavoriteButton).first);
    await tester.pumpAndSettle();

    // Le cœur du spot 1 est plein, celui du spot 2 reste vide…
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    // … et le reste de l'écran n'a pas été reconstruit.
    expect(siblingBuilds, buildsBefore);
  });
}
