import { createContext, useContext, useLayoutEffect, useState, type ReactNode } from 'react';
import { PatronFlores } from '@/ui/brand';
import misiones from '@/assets/misiones.svg';

/** Pie de página con el patrón de flores del Key Visual. Siempre ocupa todo el ancho de la pantalla; el contenido se alinea con la cabecera. */
export function Footer() {
  return (
    <footer className="relative mt-16 w-full overflow-hidden border-t bg-verde-900 text-white/80">
      <PatronFlores className="absolute inset-y-0 right-0 w-2/3 text-white/10" />
      <div className="relative flex w-full flex-wrap items-center justify-between gap-4 px-4 py-6 text-sm sm:px-6">
        <p className="max-w-2xl">
          <strong className="font-semibold text-white">ECOwiki</strong>
          <span className="mx-2 opacity-50">·</span>
          Ministerio de Ecología y Recursos Naturales Renovables de Misiones
        </p>
        {/* La firma de Misiones no se recolorea: va sobre una placa clara. */}
        <img src={misiones} alt="Misiones, Gobierno de la Provincia" className="h-9 rounded-full bg-[#f5f3ef] px-3.5 py-[0.45rem]" />
      </div>
    </footer>
  );
}

// Las vistas con sidebar sticky ponen el footer ADENTRO de su contenedor: si estuviera afuera,
// al terminar el contenedor el scroll arrastraría al sidebar hacia arriba.
const Ctx = createContext<(oculto: boolean) => void>(() => {});

export function FooterProvider({ children }: { children: (ocultoGlobal: boolean) => ReactNode }) {
  const [oculto, setOculto] = useState(false);
  return <Ctx.Provider value={setOculto}>{children(oculto)}</Ctx.Provider>;
}

/** Úsalo en una vista que renderiza su propio <Footer dentro />. */
export function useFooterPropio() {
  const set = useContext(Ctx);
  useLayoutEffect(() => {
    set(true);
    return () => set(false);
  }, [set]);
}
