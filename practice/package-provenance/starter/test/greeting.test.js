import { test } from 'node:test';
import assert from 'node:assert/strict';
import { greeting } from '../src/index.js';

test('greets a contributor', () => {
  assert.equal(greeting('Ada'), 'Welcome, Ada!');
});

test('trims surrounding spaces', () => {
  assert.equal(greeting('  Ada  '), 'Welcome, Ada!');
});
