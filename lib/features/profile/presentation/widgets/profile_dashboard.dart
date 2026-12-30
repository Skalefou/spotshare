import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/layout/breakpoints.dart';
import '../../../spots/presentation/sync/pending_spots_section.dart';
import '../../domain/user_profile.dart';
import 'dashboard_section.dart';
import 'profile_header.dart';

/// Contenu du profil, adapté à la largeur disponible :
/// - étroit : tout en une colonne qui défile ;
/// - large (tablette) : en-tête à gauche, sections à droite.
class ProfileDashboard extends StatelessWidget {
  const ProfileDashboard({required this.profile, super.key});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final header = ProfileHeader(profile: profile);
    const sections = _DashboardSections();
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < Breakpoints.expanded) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [header, const SizedBox(height: 24), sections],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 360,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: header,
              ),
            ),
            const Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: sections,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DashboardSections extends StatelessWidget {
  const _DashboardSections();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        const PendingSpotsSection(),
        DashboardSection(
          title: l10n.mySpots,
          icon: Icons.place_outlined,
          child: DashboardEmptyMessage(l10n.mySpotsEmpty),
        ),
        const SizedBox(height: 16),
        DashboardSection(
          title: l10n.myFavorites,
          icon: Icons.favorite_outline,
          child: DashboardEmptyMessage(l10n.myFavoritesEmpty),
        ),
      ],
    );
  }
}
