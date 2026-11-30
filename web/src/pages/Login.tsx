import { lazy, Suspense, useEffect, useState, type FormEvent } from 'react';
import { Navigate, useLocation, useNavigate } from 'react-router-dom';
import { motion } from 'motion/react';
import { Eye, EyeOff } from 'lucide-react';
import { useAuth } from '@/auth/AuthContext';
import { api } from '@/api/client';
import { errMsg, useAsync } from '@/lib';
import { Flor, Logo } from '@/ui/brand';
import patron from '@/assets/patron-flores.svg';
import { Button } from '@/components/ui/button';
import { Field, Input } from '@/components/ui/field';
import { alerta } from '@/ui/feedback';
import { invalidarBusqueda } from '@/layout/CommandPalette';
import { useFooterPropio } from '@/layout/Footer';
import { ThemeToggle } from '@/layout/Header';

const Altcha = lazy(() => import('@/auth/Altcha').then((m) => ({ default: m.Altcha })));

export function Login() {
  // La pantalla de ingreso ocupa todo el alto, sin pie (como en los demás sistemas Eco).
  useFooterPropio();
  const { me, login, loading } = useAuth();
  const cfg = useAsync(() => api.get<{ portal_url: string | null; login_local: boolean }>('/auth/config'), []);
  const nav = useNavigate();
  const loc = useLocation();
  const from = (loc.state as { from?: string } | null)?.from ?? '/';
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [ver, setVer] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [altcha, setAltcha] = useState('');
  const [busy, setBusy] = useState(false);
  const [sacudir, setSacudir] = useState(0);
  // Mismo aviso que en ECOsoporte. El contador permite repetirlo si el error se repite.
  useEffect(() => {
    if (error) void alerta('Revise los datos', error, 'error');
  }, [error, sacudir]);

  if (!loading && me) return <Navigate to={me.must_change_password ? '/cambiar-password' : from} replace />;

  async function onSubmit(e: FormEvent) {
    e.preventDefault();
    if (!altcha) return;
    setBusy(true);
    setError(null);
    try {
      invalidarBusqueda();
      const u = await login(email, password, altcha);
      nav(u.must_change_password ? '/cambiar-password' : from, { replace: true });
    } catch (err) {
      setError(errMsg(err));
      setPassword('');
      setSacudir((n) => n + 1);
    } finally {
      setBusy(false);
    }
  }

  return (
    <main className="grid min-h-dvh flex-1 lg:h-dvh lg:flex-none lg:grid-cols-[minmax(0,1.1fr)_minmax(0,1fr)] lg:grid-rows-[minmax(0,1fr)] lg:overflow-hidden">
      <section className="relative isolate hidden overflow-hidden bg-verde-700 p-12 text-white lg:flex lg:flex-col lg:justify-between">
        <div aria-hidden className="absolute inset-0 -z-10 bg-cover bg-center" style={{ backgroundImage: `url(${patron})` }} />
        <div className="absolute inset-0 -z-10 bg-gradient-to-t from-verde-900/85 via-verde-900/20 to-transparent" />
        <Flor className="flor-entrada size-28" />
        <div>
          <p className="mb-3 text-sm font-semibold uppercase tracking-[0.28em] text-verde-200">Ecología Misiones · ECOwiki</p>
          <h1 className="max-w-md text-5xl font-bold leading-[1.05] tracking-tight">Todo el conocimiento del <span className="text-rosa">Ministerio</span>, a un clic.</h1>
          <p className="mt-4 max-w-md leading-6 text-white/75">Procedimientos, sistemas e información de cada área.</p>
        </div>
      </section>

      {/* Se desplaza solo esta columna y sin barra visible: el ancho no cambia entre sistemas. */}
      <section className="relative flex items-start justify-center px-5 pb-3 pt-[max(1.5rem,calc(50dvh-22rem))] lg:min-h-0 lg:overflow-y-auto lg:![scrollbar-width:none] lg:[&::-webkit-scrollbar]:hidden">
        <div className="absolute right-3 top-3 [&_button]:size-10 [&_button_svg]:size-5"><ThemeToggle /></div>
        <motion.div initial={{ opacity: 0, y: 20 }} animate={{ opacity: 1, y: 0 }} transition={{ duration: 0.5, ease: [0.22, 1, 0.36, 1] }} className="ingreso-columna w-full max-w-sm">
          <Logo grande className="mb-8 flex h-12 leading-none" />
          <h2 className="text-3xl font-bold leading-9 tracking-tight">Ingresar</h2>
          <p className="mb-7 mt-1 text-sm leading-5 text-muted-foreground">Con tu cuenta del Ministerio.</p>
          {cfg.loading ? null : (
            <div className="grid gap-4 [&_input]:h-11 [&_input]:border-border [&_button[type=submit]]:border-border [&_input]:rounded-full [&_input]:text-sm [&_label]:text-sm [&_label]:leading-5">
              {cfg.data?.portal_url && (
                <Button asChild size="lg" className="w-full"><a href={cfg.data.portal_url}>Ingresar con ECOportal</a></Button>
              )}
              {cfg.data?.login_local !== false && (
                <>
                  {cfg.data?.portal_url && (
                    <div className="flex items-center gap-3 text-xs text-muted-foreground">
                      <span className="h-px flex-1 bg-border" />
                      o con tu correo y contraseña
                      <span className="h-px flex-1 bg-border" />
                    </div>
                  )}
                  <motion.form key={sacudir} animate={sacudir ? { x: [0, -10, 10, -6, 6, 0] } : {}} transition={{ duration: 0.4 }} onSubmit={onSubmit} className="grid gap-4">
                    <Field label="Correo electrónico">{(id) => <Input id={id} type="email" autoComplete="username" value={email} onChange={(e) => setEmail(e.target.value)} required />}</Field>
                    <Field label="Contraseña">
                      {(id) => (
                        <div className="relative">
                          <Input id={id} type={ver ? 'text' : 'password'} autoComplete="current-password" value={password} onChange={(e) => setPassword(e.target.value)} required className="pr-11" />
                          <button type="button" onClick={() => setVer(!ver)} aria-label={ver ? 'Ocultar contraseña' : 'Mostrar contraseña'} className="absolute right-3 top-1/2 -translate-y-1/2 text-muted-foreground transition hover:text-foreground">
                            {ver ? <EyeOff className="size-4" /> : <Eye className="size-4" />}
                          </button>
                        </div>
                      )}
                    </Field>
                    <Suspense fallback={<div className="h-14 animate-pulse rounded-xl bg-muted" />}>
                      <Altcha alVerificar={setAltcha} intento={sacudir} />
                    </Suspense>
                    <Button type="submit" variant="outline" size="lg" loading={busy} disabled={!altcha} className="w-full">Ingresar</Button>
                    {!altcha && <p className="text-center text-xs text-muted-foreground">Complete la verificación para ingresar.</p>}
                  </motion.form>
                </>
              )}
            </div>
          )}
        </motion.div>
      </section>
    </main>
  );
}
