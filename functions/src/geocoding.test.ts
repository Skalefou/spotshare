import assert from 'node:assert/strict';
import { test } from 'node:test';

import { isValidCoordinates, isValidQuery, toPlaces } from './geocoding.js';

test('toPlaces maps Geoapify results', () => {
  const body = {
    results: [
      { formatted: '12 Rue des Martyrs, Paris', lat: 48.879, lon: 2.34 },
      { formatted: 'incomplete' },
    ],
  };
  assert.deepEqual(toPlaces(body), [
    { label: '12 Rue des Martyrs, Paris', lat: 48.879, lng: 2.34 },
  ]);
});

test('toPlaces tolerates unexpected bodies', () => {
  assert.deepEqual(toPlaces(null), []);
  assert.deepEqual(toPlaces({ error: 'quota' }), []);
});

test('query and coordinates validation', () => {
  assert.equal(isValidQuery('ab'), false);
  assert.equal(isValidQuery('rue des Martyrs'), true);
  assert.equal(isValidCoordinates(48.8, 2.3), true);
  assert.equal(isValidCoordinates(91, 2.3), false);
  assert.equal(isValidCoordinates('48', 2.3), false);
});
