import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../../../spots/presentation/spot_providers.dart';
import '../../../spots/presentation/widgets/spot_strip.dart';
import 'dashboard_section.dart';

/// Historique des spots créés par l'utilisateur connecté.
class MySpotsSection extends ConsumerWidget {
  const MySpotsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return DashboardSection(
      title: l10n.mySpots,
      icon: Icons.place_outlined,
      child: AsyncValueWidget(
        value: ref.watch(mySpotsProvider),
        onRetry: () => ref.invalidate(mySpotsProvider),
        data: (spots) => spots.isEmpty
            ? DashboardEmptyMessage(l10n.mySpotsEmpty)
            : SpotStrip(spots: spots),
      ),
    );
  }
}
