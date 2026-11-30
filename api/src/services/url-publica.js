import { isIP } from 'node:net';

/**
 * ¿Se le puede mostrar esta dirección a alguien sin sesión? Solo las que usan un nombre de dominio:
 * una IP, localhost o un nombre de red interna describen la infraestructura.
 */
export function esUrlPublica(url) {
  let u;
  try { u = new URL(url); } catch { return false; }
  if (u.protocol !== 'https:' && u.protocol !== 'http:') return false;
  const host = u.hostname.replace(/^\[|\]$/g, '').replace(/\.$/, '');
  if (isIP(host) || !host.includes('.')) return false;
  return !/\.(local|lan|internal|intranet|localdomain|localhost)$/i.test(host);
}
