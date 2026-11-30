import { test } from 'node:test';
import assert from 'node:assert/strict';
import { esUrlPublica } from './url-publica.js';

test('muestra dominios y oculta direcciones internas', () => {
  assert.ok(esUrlPublica('https://ecodatos.ecologia.misiones.gob.ar'));
  for (const u of ['http://10.0.0.244', 'http://192.168.1.5:8080/x', 'http://2130706433/', 'http://[::1]/', 'http://localhost:3000',
    'http://servidor', 'http://geo.local./', 'ftp://ejemplo.gob.ar', 'no es una url', null]) {
    assert.equal(esUrlPublica(u), false, String(u));
  }
});
