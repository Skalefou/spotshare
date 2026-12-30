import 'dart:convert';

import 'package:drift/drift.dart';

/// SQLite n'a pas de type « liste » : on la range en JSON dans une
/// colonne texte (ex. `["wifi","brunch"]`).
class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) =>
      List<String>.from(jsonDecode(fromDb) as List<dynamic>);

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

/// Date stockée en millisecondes. Drift arrondit par défaut à la seconde :
/// deux spots créés dans la même seconde perdraient leur ordre.
class MillisecondsConverter extends TypeConverter<DateTime, int> {
  const MillisecondsConverter();

  @override
  DateTime fromSql(int fromDb) => DateTime.fromMillisecondsSinceEpoch(fromDb);

  @override
  int toSql(DateTime value) => value.millisecondsSinceEpoch;
}
