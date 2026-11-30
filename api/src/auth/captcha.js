// ALTCHA autoalojado (prueba de trabajo) en el ingreso propio, igual que en ECOsoporte: vence y sirve una sola vez.
import { createHmac } from 'node:crypto';
import { createChallenge, verifySolution } from 'altcha-lib/v1';
import { config } from '../config.js';
import { query } from '../db.js';
import { AppError } from '../http.js';
import { crearAlmacenJtiPostgres } from '../sso/jti-store-pg.js';

const VIGENCIA_S = 10 * 60;
const COSTO = 50_000;
// Se deriva del secreto de sesión: no hace falta configurar nada más.
const clave = createHmac('sha256', config.sessionSecret).update('altcha').digest('hex');
const usados = crearAlmacenJtiPostgres(query);

export const crearDesafio = () =>
  createChallenge({ algorithm: 'SHA-256', hmacKey: clave, maxnumber: COSTO, expires: new Date(Date.now() + VIGENCIA_S * 1000) });

const invalido = () => new AppError(400, 'captcha_invalido', 'La verificación no es válida o venció. Vuelva a completarla.');

/** Lanza 400 `captcha_invalido` si la solución falta, es falsa, venció o ya se usó. */
export async function exigirCaptcha(payload) {
  if (typeof payload !== 'string' || !payload || payload.length > 2000) throw invalido();
  let datos;
  try {
    datos = JSON.parse(Buffer.from(payload, 'base64').toString('utf8'));
  } catch {
    throw invalido();
  }
  if (datos?.algorithm !== 'SHA-256' || typeof datos.salt !== 'string' || !/[?&]expires=\d+&/.test(datos.salt)) throw invalido();
  if (!(await verifySolution(payload, clave, true).catch(() => false))) throw invalido();
  // La marca es el hash del desafío: no cambia aunque se reordene el contenido del envío.
  const ahora = Math.floor(Date.now() / 1000);
  if (!(await usados.marcarUsado(`altcha:${datos.challenge}`, ahora + VIGENCIA_S, ahora))) throw invalido();
}
