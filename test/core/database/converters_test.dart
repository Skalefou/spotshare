import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/database/converters.dart';

void main() {
  test('StringListConverter keeps order and special characters', () {
    const converter = StringListConverter();
    const tags = ['café', 'l"heure d\'or', 'a,b'];

    expect(converter.fromSql(converter.toSql(tags)), tags);
    expect(converter.fromSql(converter.toSql(const [])), isEmpty);
  });

  test('MillisecondsConverter keeps sub-second precision', () {
    const converter = MillisecondsConverter();
    final date = DateTime(2026, 12, 30, 10, 15, 30, 123);

    expect(converter.fromSql(converter.toSql(date)), date);
  });
}
