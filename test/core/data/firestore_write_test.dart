import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/data/firestore_write.dart';
import 'package:spotshare/core/error/failure.dart';

void main() {
  const patience = Duration(milliseconds: 20);

  test('offline, completes without waiting for the server', () async {
    final serverAnswer = Completer<void>(); // ne répond jamais

    await expectLater(
      writeWithoutBlocking(() => serverAnswer.future, patience: patience),
      completes,
    );
  });

  test('accepts a write that returns a value', () async {
    await expectLater(
      writeWithoutBlocking(() => Future<int>.value(1), patience: patience),
      completes,
    );
  });

  test('online, reports a rejected write', () async {
    await expectLater(
      writeWithoutBlocking(
        () async => throw FirebaseException(
          plugin: 'cloud_firestore',
          code: 'permission-denied',
        ),
        patience: patience,
      ),
      throwsA(isA<PermissionFailure>()),
    );
  });

  test('a rejection received later does not crash the app', () async {
    final serverAnswer = Completer<void>();
    await writeWithoutBlocking(() => serverAnswer.future, patience: patience);

    // Une erreur non gérée ferait échouer ce test.
    serverAnswer.completeError(Exception('rejected'));
    await pumpEventQueue();
  });
}
