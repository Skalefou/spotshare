import 'package:material_ui/material_ui.dart';

import '../../../../core/layout/breakpoints.dart';
import '../../../spots/presentation/sync/pending_spots_section.dart';
import '../../domain/user_profile.dart';
import 'favorite_spots_section.dart';
import 'my_spots_section.dart';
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
    return const Column(
      children: [
        PendingSpotsSection(),
        MySpotsSection(),
        SizedBox(height: 16),
        FavoriteSpotsSection(),
      ],
    );
  }
}
