import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/section_title.dart';
import '../../domain/spot.dart';
import '../spot_category_ui.dart';
import 'spot_rating_summary.dart';

/// Informations détaillées : titre, catégorie, note, adresse, description,
/// tags et auteur.
class SpotInfoSection extends StatelessWidget {
  const SpotInfoSection({required this.spot, super.key});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Chip(
            avatar: Icon(spot.category.icon, size: 18),
            label: Text(spot.category.label(l10n)),
            visualDensity: VisualDensity.compact,
          ),
          const SizedBox(height: 8),
          SectionTitle(spot.title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          SpotRatingSummary(spot: spot),
          const SizedBox(height: 16),
          _IconLine(
            icon: Icons.place_outlined,
            label: l10n.spotAddress,
            text: spot.address,
          ),
          const SizedBox(height: 8),
          _IconLine(
            icon: Icons.person_outline,
            label: null,
            text: l10n.spotSharedBy(spot.authorName),
          ),
          const SizedBox(height: 24),
          SectionTitle(l10n.spotDescription),
          const SizedBox(height: 8),
          // Sélectionnable : on peut copier une adresse ou un horaire.
          SelectableText(spot.description, style: theme.textTheme.bodyLarge),
          if (spot.tags.isNotEmpty) ...[
            const SizedBox(height: 24),
            _TagList(tags: spot.tags),
          ],
        ],
      ),
    );
  }
}

class _IconLine extends StatelessWidget {
  const _IconLine({required this.icon, required this.text, this.label});

  final IconData icon;
  final String text;

  /// Libellé lu par le lecteur d'écran avant le texte (ex. « Adresse »).
  final String? label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      label: label,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: colors.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _TagList extends StatelessWidget {
  const _TagList({required this.tags});

  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.spotTags,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final tag in tags)
            Chip(
              label: Text('#$tag'),
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
    );
  }
}
