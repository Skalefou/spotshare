import assert from 'node:assert/strict';
import { test } from 'node:test';

import { toRatingTotals } from './rating.js';

test('totals come from the aggregation', () => {
  assert.deepEqual(toRatingTotals(9, 2), { ratingSum: 9, ratingCount: 2 });
});

test('no review means a zero rating', () => {
  assert.deepEqual(toRatingTotals(null, 0), { ratingSum: 0, ratingCount: 0 });
  assert.deepEqual(toRatingTotals(undefined, 0), { ratingSum: 0, ratingCount: 0 });
});
