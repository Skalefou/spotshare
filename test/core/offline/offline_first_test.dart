import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/offline/offline_first.dart';
import 'package:spotshare/core/offline/remote_snapshot.dart';

void main() {
  late StreamController<List<String>> local;
  late StreamController<RemoteSnapshot<List<String>>> remote;
  late List<Object> events;

  setUp(() {
    local = StreamController();
    remote = StreamController();
    events = [];
    final subscription = offlineFirst<List<String>>(
      local: local.stream,
      remote: remote.stream,
      // Comme Drift : enregistrer une donnée fait réémettre le flux local.
      save: (snapshot) async {
        if (snapshot.value.isNotEmpty) local.add(snapshot.value);
      },
      isEmpty: (value) => value.isEmpty,
    ).listen(events.add, onError: events.add);
    addTearDown(subscription.cancel);
  });

  test('shows the cache before the server answers', () async {
    local.add(['cached']);
    await pumpEventQueue();

    expect(events, [
      ['cached'],
    ]);
  });

  test('then shows what the server sent', () async {
    local.add(['cached']);
    remote.add((value: ['fresh'], isFromCache: false));
    await pumpEventQueue();

    expect(events, [
      ['cached'],
      ['fresh'],
    ]);
  });

  test('an empty cache waits for the server', () async {
    local.add([]);
    await pumpEventQueue();
    expect(events, isEmpty);

    remote.add((value: ['fresh'], isFromCache: false));
    await pumpEventQueue();
    expect(events, [
      ['fresh'],
    ]);
  });

  test('reports "no data" once when both sides are empty', () async {
    local.add([]);
    remote
      ..add((value: [], isFromCache: true))
      ..add((value: [], isFromCache: false));
    await pumpEventQueue();

    expect(events, [isEmpty]);
  });

  test('hides server errors while the cache is displayed', () async {
    local.add(['cached']);
    await pumpEventQueue();
    remote.addError('offline');
    await pumpEventQueue();

    expect(events, [
      ['cached'],
    ]);
  });

  test('forwards server errors when there is nothing to show', () async {
    local.add([]);
    remote.addError('offline');
    await pumpEventQueue();

    expect(events, ['offline']);
  });
}
