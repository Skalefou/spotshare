import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../spots/domain/geo_position.dart';
import '../../domain/nearby_spot.dart';
import '../map_providers.dart';
import 'selected_spot_card.dart';
import 'spot_marker.dart';

/// Carte OpenStreetMap avec regroupement des spots proches (clustering).
///
/// OSM ne demande aucune clé d'API : rien de secret côté client.
class SpotsMap extends ConsumerStatefulWidget {
  const SpotsMap({required this.spots, super.key});

  final List<NearbySpot> spots;

  /// Centre par défaut si la position est inconnue (Paris).
  static const LatLng defaultCenter = LatLng(48.8566, 2.3522);

  @override
  ConsumerState<SpotsMap> createState() => _SpotsMapState();
}

class _SpotsMapState extends ConsumerState<SpotsMap> {
  final _mapController = MapController();

  /// Spot dont l'aperçu est affiché. État purement local à la carte :
  /// ValueNotifier → seul l'aperçu se reconstruit, pas la carte.
  final _selected = ValueNotifier<NearbySpot?>(null);

  @override
  void dispose() {
    _mapController.dispose();
    _selected.dispose();
    super.dispose();
  }

  static LatLng _latLng(GeoPosition p) => LatLng(p.latitude, p.longitude);

  /// Zoom qui fait tenir le rayon choisi à l'écran.
  static double _zoomFor(double? radiusKm) => switch (radiusKm) {
    null => 11,
    <= 1 => 14.5,
    <= 5 => 12.3,
    _ => 11.3,
  };

  void _recenter() {
    final position = ref.read(currentPositionProvider).value;
    if (position == null) return;
    _mapController.move(
      _latLng(position),
      _zoomFor(ref.read(mapRadiusProvider)),
    );
  }

  void _onMarkerTap(Marker marker) {
    final id = (marker.key! as ValueKey<String>).value;
    _selected.value = widget.spots.firstWhere((s) => s.spot.id == id);
  }

  @override
  Widget build(BuildContext context) {
    // Centrer la carte quand la position arrive ou que le rayon change.
    // Pendant un rechargement (bouton « Ma position »), Riverpod garde
    // l'ancienne valeur : on attend la fin du chargement, pas une valeur.
    ref
      ..listen(currentPositionProvider, (_, next) {
        if (!next.isLoading && next.hasValue) _recenter();
      })
      ..listen(mapRadiusProvider, (_, _) => _recenter());

    final position = ref.watch(currentPositionProvider).value;
    final radiusKm = ref.watch(mapRadiusProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: position == null
                ? SpotsMap.defaultCenter
                : _latLng(position),
            initialZoom: _zoomFor(radiusKm),
            onTap: (_, _) => _selected.value = null,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              // Exigé par la politique d'usage des tuiles OSM.
              userAgentPackageName: 'com.esgi.spotshare',
              // Thème sombre : tuiles inversées plutôt qu'un fond aveuglant.
              tileBuilder: isDark ? darkModeTileBuilder : null,
            ),
            if (position != null && radiusKm != null)
              _RadiusCircleLayer(center: _latLng(position), radiusKm: radiusKm),
            if (position != null) _UserMarkerLayer(point: _latLng(position)),
            _SpotClusterLayer(spots: widget.spots, onMarkerTap: _onMarkerTap),
            // Mention obligatoire des contributeurs OpenStreetMap.
            const _OsmAttribution(),
          ],
        ),
        _MapControls(
          selected: _selected,
          onLocate: () => ref.invalidate(currentPositionProvider),
        ),
      ],
    );
  }
}

/// Cercle du rayon de recherche autour de l'utilisateur.
class _RadiusCircleLayer extends StatelessWidget {
  const _RadiusCircleLayer({required this.center, required this.radiusKm});

  final LatLng center;
  final double radiusKm;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return CircleLayer(
      circles: [
        CircleMarker(
          point: center,
          radius: radiusKm * 1000,
          useRadiusInMeter: true,
          color: colors.primary.withValues(alpha: 0.08),
          borderColor: colors.primary,
          borderStrokeWidth: 2,
        ),
      ],
    );
  }
}

/// Point bleu de l'utilisateur.
class _UserMarkerLayer extends StatelessWidget {
  const _UserMarkerLayer({required this.point});

  final LatLng point;

  @override
  Widget build(BuildContext context) {
    return MarkerLayer(
      markers: [
        Marker(
          point: point,
          width: 22,
          height: 22,
          child: const UserLocationDot(),
        ),
      ],
    );
  }
}

/// Bouton « Ma position » et aperçu du spot sélectionné.
class _MapControls extends StatelessWidget {
  const _MapControls({required this.selected, required this.onLocate});

  final ValueNotifier<NearbySpot?> selected;
  final VoidCallback onLocate;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          right: 16,
          bottom: 16,
          child: SafeArea(
            child: FloatingActionButton.small(
              heroTag: null,
              tooltip: context.l10n.myLocation,
              onPressed: onLocate,
              child: const Icon(Icons.my_location),
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 72,
          bottom: 16,
          child: SafeArea(
            child: ValueListenableBuilder<NearbySpot?>(
              valueListenable: selected,
              builder: (context, spot, _) => AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: spot == null
                    ? const SizedBox.shrink()
                    : SelectedSpotCard(
                        key: ValueKey(spot.spot.id),
                        nearby: spot,
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Couche des spots, regroupés en bulles quand ils sont proches.
class _SpotClusterLayer extends StatelessWidget {
  const _SpotClusterLayer({required this.spots, required this.onMarkerTap});

  final List<NearbySpot> spots;
  final void Function(Marker) onMarkerTap;

  @override
  Widget build(BuildContext context) {
    return MarkerClusterLayerWidget(
      options: MarkerClusterLayerOptions(
        maxClusterRadius: 60,
        // 48 px : taille minimale d'une zone tactile.
        size: const Size(48, 48),
        // Un tap sur une bulle zoome pour la « dégrouper ».
        zoomToBoundsOnClick: true,
        showPolygon: false,
        onMarkerTap: onMarkerTap,
        markers: [
          for (final nearby in spots)
            Marker(
              // La clé permet de retrouver le spot lors du tap.
              key: ValueKey(nearby.spot.id),
              point: LatLng(
                nearby.spot.position.latitude,
                nearby.spot.position.longitude,
              ),
              width: 48,
              height: 48,
              child: Semantics(
                button: true,
                label: nearby.spot.title,
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: SpotMarker(category: nearby.spot.category),
                ),
              ),
            ),
        ],
        builder: (context, markers) => Semantics(
          button: true,
          label: context.l10n.mapClusterSemantics(markers.length),
          excludeSemantics: true,
          child: ClusterBubble(count: markers.length),
        ),
      ),
    );
  }
}

class _OsmAttribution extends StatelessWidget {
  const _OsmAttribution();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: Alignment.bottomLeft,
      child: ColoredBox(
        color: theme.colorScheme.surface.withValues(alpha: 0.7),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          child: Text(
            context.l10n.mapAttribution,
            style: theme.textTheme.labelSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
