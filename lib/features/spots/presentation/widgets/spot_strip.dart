import 'package:material_ui/material_ui.dart';

import '../../domain/spot.dart';
import 'spot_card.dart';

/// Rangée horizontale de spots, construite à la demande pendant le
/// défilement (`ListView.separated`).
class SpotStrip extends StatelessWidget {
  const SpotStrip({required this.spots, this.hasHero, super.key});

  final List<Spot> spots;

  /// Indique si la photo d'un spot s'anime vers la fiche (oui par défaut).
  /// À désactiver pour un spot affiché deux fois sur le même écran : un tag
  /// `Hero` doit y être unique.
  final bool Function(Spot spot)? hasHero;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: spots.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final spot = spots[index];
          return SizedBox(
            key: ValueKey(spot.id),
            width: 220,
            child: HeroMode(
              enabled: hasHero?.call(spot) ?? true,
              child: SpotCard(spot: spot),
            ),
          );
        },
      ),
    );
  }
}
