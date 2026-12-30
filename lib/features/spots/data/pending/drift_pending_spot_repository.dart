import 'dart:io';

import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/geo_position.dart';
import '../../domain/pending_spot.dart';
import '../../domain/pending_spot_repository.dart';
import '../../domain/spot.dart';
import '../../domain/spot_photo.dart';
import 'pending_photo_files.dart';

/// [PendingSpotRepository] : textes dans SQLite, photos dans des fichiers.
class DriftPendingSpotRepository implements PendingSpotRepository {
  DriftPendingSpotRepository(this._db, this._files);

  final AppDatabase _db;
  final PendingPhotoFiles _files;

  @override
  Stream<List<PendingSpot>> watchPending(String authorId) =>
      _pendingOf(authorId).watch().asyncMap(_toEntities);

  /// Drift ne voit que les écritures de sa propre connexion.
  @override
  void refresh() =>
      _db.markTablesUpdated([_db.pendingSpots, _db.pendingPhotos]);

  @override
  Future<List<PendingSpot>> getPending(String authorId) async =>
      _toEntities(await _pendingOf(authorId).get());

  @override
  Future<PendingSpot?> find(String spotId) async {
    final query = _db.select(_db.pendingSpots)
      ..where((t) => t.id.equals(spotId));
    return (await _toEntities(await query.get())).firstOrNull;
  }

  @override
  Future<void> add(
    Spot spot,
    List<SpotPhoto> photos, {
    bool isEdit = false,
    List<String> removedPhotoUrls = const [],
  }) async {
    // Fichiers d'abord, base ensuite : si l'application est tuée entre les
    // deux, la file ne contient jamais un spot dont les photos manquent.
    final rows = <PendingPhotoRow>[];
    for (final (position, photo) in photos.indexed) {
      rows.add(switch (photo) {
        LocalPhoto(:final bytes, :final contentType) => PendingPhotoRow(
          spotId: spot.id,
          position: position,
          fileName: await _files.write(
            spotId: spot.id,
            position: position,
            bytes: bytes,
            contentType: contentType,
          ),
          contentType: contentType,
        ),
        RemotePhoto(:final url) => PendingPhotoRow(
          spotId: spot.id,
          position: position,
          contentType: 'image/jpeg', // inutilisé : rien à envoyer
          uploadedUrl: url,
        ),
      });
    }
    // Un `batch` est une transaction : tout est écrit, ou rien.
    await _db.batch((batch) {
      batch
        ..deleteWhere(_db.pendingPhotos, (t) => t.spotId.equals(spot.id))
        ..insertAll(_db.pendingPhotos, rows)
        ..insert(
          _db.pendingSpots,
          _toRow(spot, isEdit, removedPhotoUrls),
          mode: InsertMode.insertOrReplace,
        );
    });
  }

  @override
  Future<Uint8List> readPhoto(PendingPhoto photo) =>
      File(photo.filePath!).readAsBytes();

  @override
  Future<void> markPhotoUploaded(PendingPhoto photo, String url) {
    final query = _db.update(_db.pendingPhotos)
      ..where(
        (t) =>
            t.spotId.equals(photo.spotId) & t.position.equals(photo.position),
      );
    return query.write(PendingPhotosCompanion(uploadedUrl: Value(url)));
  }

  @override
  Future<void> setStatus(String spotId, PendingSpotStatus status) {
    final query = _db.update(_db.pendingSpots)
      ..where((t) => t.id.equals(spotId));
    return query.write(PendingSpotsCompanion(status: Value(status)));
  }

  @override
  Future<void> remove(String spotId) async {
    await _db.batch((batch) {
      batch
        ..deleteWhere(_db.pendingSpots, (t) => t.id.equals(spotId))
        ..deleteWhere(_db.pendingPhotos, (t) => t.spotId.equals(spotId));
    });
    await _files.deleteAll(spotId);
  }

  SimpleSelectStatement<$PendingSpotsTable, PendingSpotRow> _pendingOf(
    String authorId,
  ) => _db.select(_db.pendingSpots)
    ..where((t) => t.authorId.equals(authorId))
    ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);

  Future<List<PendingSpot>> _toEntities(List<PendingSpotRow> rows) async => [
    for (final row in rows)
      PendingSpot(
        spot: row.toSpot(),
        photos: await _photosOf(row.id),
        status: row.status,
        isEdit: row.isEdit,
        removedPhotoUrls: row.removedPhotoUrls,
      ),
  ];

  Future<List<PendingPhoto>> _photosOf(String spotId) async {
    final query = _db.select(_db.pendingPhotos)
      ..where((t) => t.spotId.equals(spotId))
      ..orderBy([(t) => OrderingTerm.asc(t.position)]);
    return [
      for (final row in await query.get())
        PendingPhoto(
          spotId: row.spotId,
          position: row.position,
          filePath: switch (row.fileName) {
            final name? => await _files.pathOf(name),
            null => null,
          },
          contentType: row.contentType,
          uploadedUrl: row.uploadedUrl,
        ),
    ];
  }

  static PendingSpotRow _toRow(
    Spot spot,
    bool isEdit,
    List<String> removedPhotoUrls,
  ) => PendingSpotRow(
    id: spot.id,
    title: spot.title,
    description: spot.description,
    category: spot.category,
    address: spot.address,
    latitude: spot.position.latitude,
    longitude: spot.position.longitude,
    authorId: spot.authorId,
    authorName: spot.authorName,
    tags: spot.tags,
    status: PendingSpotStatus.waiting,
    isEdit: isEdit,
    removedPhotoUrls: removedPhotoUrls,
    createdAt: spot.createdAt,
  );
}

extension on PendingSpotRow {
  /// Sans `photoUrls` : elles n'existent qu'après l'envoi des photos.
  Spot toSpot() => Spot(
    id: id,
    title: title,
    description: description,
    category: category,
    address: address,
    position: GeoPosition(latitude: latitude, longitude: longitude),
    authorId: authorId,
    authorName: authorName,
    createdAt: createdAt,
    tags: tags,
  );
}
