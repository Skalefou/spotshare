import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/spots/data/local/cached_spot_mapper.dart';

import '../../../../helpers/fakes.dart';

void main() {
  test('a spot survives the round trip to its SQLite row', () {
    final spot = testSpot.copyWith(favoriteCount: 3, commentCount: 5);

    expect(spot.toCachedRow().toEntity(), spot);
  });
}
