import assert from 'node:assert/strict';
import { test } from 'node:test';

import { ratingDelta } from './rating.js';

test('new review adds its rating', () => {
  assert.deepEqual(ratingDelta(undefined, 4), { sum: 4, count: 1 });
});

test('edited review only applies the difference', () => {
  assert.deepEqual(ratingDelta(2, 5), { sum: 3, count: 0 });
});

test('deleted review removes its rating', () => {
  assert.deepEqual(ratingDelta(3, undefined), { sum: -3, count: -1 });
});

test('invalid ratings are ignored', () => {
  assert.deepEqual(ratingDelta(undefined, 9), { sum: 0, count: 0 });
  assert.deepEqual(ratingDelta('5', 4), { sum: 4, count: 1 });
});
