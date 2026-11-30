import '../../../core/l10n/l10n.dart';

/// « 350 m » sous 1 km, sinon « 2.4 km ».
String formatDistance(double meters, AppLocalizations l10n) => meters < 1000
    ? l10n.distanceMeters(meters.round())
    : l10n.distanceKm((meters / 1000).toStringAsFixed(1));
