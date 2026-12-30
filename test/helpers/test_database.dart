import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/database/app_database.dart';

/// Base SQLite en mémoire, fermée automatiquement à la fin du test.
AppDatabase createTestDatabase() {
  final database = AppDatabase(
    DatabaseConnection(
      NativeDatabase.memory(),
      // Sans ça, drift garde un Timer actif à la fin des tests de widgets.
      closeStreamsSynchronously: true,
    ),
  );
  addTearDown(database.close);
  return database;
}
