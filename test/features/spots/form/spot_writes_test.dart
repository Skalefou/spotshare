import 'package:cloud_functions/cloud_functions.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/spots/data/cloud_functions_geocoding_repository.dart';
import 'package:spotshare/features/spots/data/local/spot_local_data_source.dart';
import 'package:spotshare/features/spots/data/spot_remote_data_source.dart';
import 'package:spotshare/features/spots/data/spot_repository_impl.dart';
import 'package:spotshare/features/spots/domain/geo_position.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/test_database.dart';

class MockFunctions extends Mock implements FirebaseFunctions {}

class MockCallable extends Mock implements HttpsCallable {}

class MockCallableResult extends Mock implements HttpsCallableResult<Object?> {}

void main() {
  group('SpotRepositoryImpl writes', () {
    test('creates a spot with zeroed counters', () async {
      final firestore = FakeFirebaseFirestore();
      final repository = SpotRepositoryImpl(
        SpotRemoteDataSource(firestore),
        SpotLocalDataSource(createTestDatabase()),
      );

      final id = repository.newSpotId();
      await repository.createSpot(testSpot.copyWith(id: id, ratingSum: 99));

      final doc = (await firestore.collection('spots').doc(id).get()).data()!;
      expect(doc['title'], testSpot.title);
      expect(doc['category'], 'cafe');
      expect(doc['ratingSum'], 0); // jamais écrit par le client
      expect(doc['favoriteCount'], 0);
      expect(doc['authorId'], 'uid-1');
    });

    test('creating the same spot twice keeps the first one', () async {
      final firestore = FakeFirebaseFirestore();
      final repository = SpotRepositoryImpl(
        SpotRemoteDataSource(firestore),
        SpotLocalDataSource(createTestDatabase()),
      );
      await repository.createSpot(testSpot);
      final document = firestore.collection('spots').doc(testSpot.id);
      await document.update({'ratingSum': 5}); // noté entre-temps

      await repository.createSpot(testSpot.copyWith(title: 'Renvoi'));

      final doc = (await document.get()).data()!;
      expect(doc['title'], testSpot.title);
      expect(doc['ratingSum'], 5);
    });

    test('updates only editable fields', () async {
      final firestore = FakeFirebaseFirestore();
      final repository = SpotRepositoryImpl(
        SpotRemoteDataSource(firestore),
        SpotLocalDataSource(createTestDatabase()),
      );
      await repository.createSpot(testSpot);

      await repository.updateSpot(
        testSpot.copyWith(title: 'Nouveau titre', authorId: 'hacker'),
      );

      final doc = (await firestore.collection('spots').doc(testSpot.id).get())
          .data()!;
      expect(doc['title'], 'Nouveau titre');
      expect(doc['authorId'], 'uid-1');
    });
  });

  group('CloudFunctionsGeocodingRepository', () {
    late MockFunctions functions;
    late MockCallable callable;

    setUp(() {
      functions = MockFunctions();
      callable = MockCallable();
      when(() => functions.httpsCallable(any())).thenReturn(callable);
    });

    test('maps search results', () async {
      final result = MockCallableResult();
      when(() => result.data).thenReturn({
        'results': [
          {'label': 'Rue des Martyrs, Paris', 'lat': 48.879, 'lng': 2.34},
        ],
      });
      when(() => callable.call<Object?>(any())).thenAnswer((_) async => result);

      final places = await CloudFunctionsGeocodingRepository(functions)
          .search('martyrs');

      verify(() => functions.httpsCallable('geocodeSearch')).called(1);
      expect(places.single.label, 'Rue des Martyrs, Paris');
      expect(places.single.position.latitude, 48.879);
    });

    test('maps function errors to failures', () async {
      when(() => callable.call<Object?>(any())).thenThrow(
        FirebaseFunctionsException(message: 'no', code: 'unauthenticated'),
      );

      await expectLater(
        CloudFunctionsGeocodingRepository(functions)
            .reverse(const GeoPosition(latitude: 1, longitude: 1)),
        throwsA(isA<PermissionFailure>()),
      );
    });
  });
}
