import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/router/app_routes.dart';
import '../../../spots/presentation/spot_category_ui.dart';
import '../../domain/user_profile.dart';
import 'user_avatar.dart';

/// En-tête du tableau de bord : avatar, nom, bio, préférences.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({required this.profile, super.key});

  final UserProfile profile;

  /// Tag Hero partagé avec l'écran d'édition (transition animée).
  static String avatarHeroTag(String uid) => 'avatar-$uid';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Hero(
          tag: avatarHeroTag(profile.uid),
          child: UserAvatar(
            name: profile.displayName,
            imageUrl: profile.avatarUrl,
            radius: 48,
          ),
        ),
        const SizedBox(height: 12),
        SectionTitle(profile.displayName, style: textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(
          profile.bio.isEmpty ? l10n.bioPlaceholder : profile.bio,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium,
        ),
        if (profile.favoriteCategories.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              for (final category in profile.favoriteCategories)
                Chip(
                  avatar: Icon(category.icon, size: 18),
                  label: Text(category.label(l10n)),
                ),
            ],
          ),
        ],
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () => context.push(AppRoutes.editProfile),
          icon: const Icon(Icons.edit_outlined),
          label: Text(l10n.profileEdit),
        ),
      ],
    );
  }
}
