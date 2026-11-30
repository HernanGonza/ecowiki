import { Link } from 'react-router-dom';
import { Flor } from '@/ui/brand';
import { Alert } from '@/components/ui/page';
import { Button } from '@/components/ui/button';

export function NoEncontrado() {
  return (
    <div className="mx-auto grid max-w-md place-items-center gap-4 px-4 py-24 text-center">
      <Flor className="size-20 animate-float opacity-90" />
      <h1 className="text-2xl font-bold">No encontrado</h1>
      <p className="text-muted-foreground">La página que se busca no existe o no hay acceso a ella.</p>
      <Button asChild><Link to="/">Volver al inicio</Link></Button>
    </div>
  );
}

/** Carga: la flor que respira, igual en todos los sistemas Eco. */
export function Cargando({ texto = 'Cargando…' }: { variante?: 'texto' | 'tarjetas' | 'tabla'; texto?: string }) {
  return (
    <div role="status" className="flex min-h-60 flex-col items-center justify-center gap-3 text-muted-foreground">
      <Flor className="size-14 animate-respirar motion-reduce:animate-none" />
      <span className="text-sm">{texto}</span>
    </div>
  );
}

export function ErrorMsg({ msg }: { msg: string | null }) {
  return msg ? <Alert fijo>{msg}</Alert> : null;
}
