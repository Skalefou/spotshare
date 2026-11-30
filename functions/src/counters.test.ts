import assert from 'node:assert/strict';
import { test } from 'node:test';

import { counterDelta } from './counters.js';

test('creation increments', () => assert.equal(counterDelta(false, true), 1));
test('deletion decrements', () => assert.equal(counterDelta(true, false), -1));
test('update does not change the count', () => assert.equal(counterDelta(true, true), 0));
