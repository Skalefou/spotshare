import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../../map/presentation/map_providers.dart';
import '../../data/spot_data_providers.dart';
import '../../domain/geo_position.dart';
import '../../domain/geocoding_repository.dart';
import 'address_search_sheet.dart';

/// Emplacement du spot : position GPS ou adresse recherchée.
class LocationFormField extends FormField<Place> {
  LocationFormField({super.initialValue, super.onSaved, super.key})
    : super(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: (value) => value == null ? '' : null,
        builder: (field) => _LocationFieldBody(field: field),
      );
}

class _LocationFieldBody extends ConsumerStatefulWidget {
  const _LocationFieldBody({required this.field});

  final FormFieldState<Place> field;

  @override
  ConsumerState<_LocationFieldBody> createState() => _LocationFieldBodyState();
}

class _LocationFieldBodyState extends ConsumerState<_LocationFieldBody> {
  /// Recherche GPS en cours (seul le bouton GPS l'écoute).
  final _locating = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _locating.dispose();
    super.dispose();
  }

  /// Position GPS, puis adresse correspondante via la Cloud Function.
  Future<void> _useMyLocation() async {
    _locating.value = true;
    try {
      final position = await ref
          .read(locationRepositoryProvider)
          .currentPosition();
      final label = await _addressOf(position);
      widget.field.didChange((label: label, position: position));
    } on Object catch (error) {
      if (mounted) showErrorSnackBar(context, error);
    } finally {
      if (mounted) _locating.value = false;
    }
  }

  /// Si le géocodage inverse échoue (hors-ligne, quota…), on garde la
  /// position avec ses coordonnées comme adresse : le spot reste créable.
  Future<String> _addressOf(GeoPosition position) async {
    try {
      final label = await ref
          .read(geocodingRepositoryProvider)
          .reverse(position);
      if (label != null) return label;
    } on Object {
      // repli ci-dessous
    }
    return '${position.latitude.toStringAsFixed(5)}, '
        '${position.longitude.toStringAsFixed(5)}';
  }

  Future<void> _search() async {
    final place = await showAddressSearchSheet(context);
    if (place != null) widget.field.didChange(place);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final place = widget.field.value;
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (place != null) ...[
          _LocationPreview(place: place),
          const SizedBox(height: 8),
        ],
        Wrap(
          spacing: 8,
          children: [
            ValueListenableBuilder<bool>(
              valueListenable: _locating,
              builder: (context, locating, _) => OutlinedButton.icon(
                onPressed: locating ? null : _useMyLocation,
                icon: locating
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.my_location),
                label: Text(l10n.useMyLocation),
              ),
            ),
            OutlinedButton.icon(
              onPressed: _search,
              icon: const Icon(Icons.search),
              label: Text(l10n.searchAddress),
            ),
          ],
        ),
        if (widget.field.hasError)
          Text(l10n.locationRequired, style: TextStyle(color: colors.error)),
      ],
    );
  }
}

/// Mini-carte non interactive + adresse retenue.
class _LocationPreview extends StatelessWidget {
  const _LocationPreview({required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    final point = LatLng(place.position.latitude, place.position.longitude);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: 140,
            child: FlutterMap(
              // La clé recrée la carte quand le lieu change (recentrage).
              key: ValueKey(point),
              options: MapOptions(
                initialCenter: point,
                initialZoom: 15,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.none,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.esgi.spotshare',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: point,
                      width: 36,
                      height: 36,
                      alignment: Alignment.topCenter,
                      child: Icon(
                        Icons.place,
                        size: 36,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.place_outlined, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(place.label)),
          ],
        ),
      ],
    );
  }
}
