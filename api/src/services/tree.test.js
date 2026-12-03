import test from 'node:test';
import assert from 'node:assert/strict';
import { buildTree, canReparent, indexSections } from './tree.js';

const S = (id, slug, padre_id = null, acceso = 'general', orden = 0) => ({
  id, slug, titulo: slug, descripcion: null, icono: null, orden, acceso, padre_id,
});

test('restringido se hereda a los hijos y se oculta a usuarios generales', () => {
  const secs = [S('a', 'a'), S('b', 'b', null, 'restringido'), S('c', 'c', 'b')];
  const pages = [
    { id: 'p1', section_id: 'a', slug: 'indice', titulo: 'A', acceso: 'general' },
    { id: 'p2', section_id: 'c', slug: 'indice', titulo: 'C', acceso: 'general' },
    { id: 'p3', section_id: 'a', slug: 'x', titulo: 'X', acceso: 'restringido' },
  ];
  const general = buildTree(secs, pages, false);
  assert.deepEqual(general.map((n) => n.slug), ['a']);
  assert.deepEqual(general[0].pages.map((p) => p.slug), ['indice']);
  const admin = buildTree(secs, pages, true);
  assert.deepEqual(admin.map((n) => n.slug), ['a', 'b']);
  assert.equal(admin[1].children[0].restringido, true);
});

test('máximo cuatro niveles y sin ciclos', () => {
  const secs = [S('1', 'n1'), S('2', 'n2', '1'), S('3', 'n3', '2'), S('4', 'n4', '3'), S('x', 'otro')];
  const idx = indexSections(secs);
  assert.equal(idx.get('4').depth, 4);
  assert.equal(canReparent(idx, null, '4'), false); // un quinto nivel
  assert.equal(canReparent(idx, null, '3'), true);
  assert.equal(canReparent(idx, '1', '4'), false); // ciclo
  assert.equal(canReparent(idx, 'x', '3'), true);
  assert.equal(canReparent(idx, '1', 'x'), false); // n1→…→n4 bajo x pasaría a 5 niveles
});
