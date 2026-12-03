import ReactMarkdown, { type Components } from 'react-markdown';
import remarkGfm from 'remark-gfm';
import rehypeSanitize from 'rehype-sanitize';
import rehypeSlug from 'rehype-slug';
import { useState, type ReactNode } from 'react';
import { Link, useLocation } from 'react-router-dom';
import { Check, Copy, ExternalLink } from 'lucide-react';
import { cn } from '@/ui/cn';

// Sanitización obligatoria: rehype-sanitize con el esquema por defecto (sin HTML crudo,
// sin javascript: en enlaces). react-markdown no interpreta HTML embebido salvo que se le pida.
// rehype-slug va DESPUÉS de sanitize: así los ids de los títulos (para el índice lateral)
// no reciben el prefijo `user-content-` y siguen siendo seguros (generados, no del autor).
const remarkPlugins = [remarkGfm];
const rehypePlugins = [rehypeSanitize, rehypeSlug];

const EXTERNAL = /^[a-z][a-z0-9+.-]*:/i; // http:, https:, mailto:, etc.

/** Bloque de código con botón de copiar (los fragmentos de la plantilla se copian y pegan tal cual). */
function Codigo({ children }: { children?: ReactNode }) {
  const [ok, setOk] = useState(false);
  const texto = (n: ReactNode): string => (typeof n === 'string' ? n : Array.isArray(n) ? n.map(texto).join('') : n && typeof n === 'object' && 'props' in n ? texto((n as { props: { children?: ReactNode } }).props.children) : '');
  return (
    <div className="not-prose relative my-4">
      <pre className="overflow-x-auto rounded-2xl border bg-muted/60 p-4 pr-24 text-[0.8rem] leading-relaxed">{children}</pre>
      <button
        type="button"
        onClick={() => { void navigator.clipboard?.writeText(texto(children).replace(/\n$/, '')).then(() => { setOk(true); setTimeout(() => setOk(false), 1500); }); }}
        className="absolute right-2.5 top-2.5 inline-flex items-center gap-1.5 rounded-full border bg-card px-3 py-1 text-xs font-semibold shadow-sm transition hover:border-primary/50"
      >
        {ok ? <Check className="size-3.5" /> : <Copy className="size-3.5" />}{ok ? 'Copiado' : 'Copiar'}
      </button>
    </div>
  );
}

export function MarkdownView({ source, className }: { source: string; className?: string }) {
  const { pathname } = useLocation();

  const components: Components = {
    pre: ({ children }) => <Codigo>{children}</Codigo>,
    img: ({ src, alt }) => <img src={src} alt={alt ?? ''} loading="lazy" className="my-3 w-full max-w-3xl rounded-2xl border bg-card" />,
    a({ href, children }) {
      if (!href) return <span>{children}</span>;
      if (href.startsWith('#')) return <a href={href}>{children}</a>;
      // Rutas que atiende el servidor (guía /eco/, /api/, /sso/): carga completa, no navegación interna de la app.
      if (/^\/(eco|api|sso)(\/|$)/.test(href)) return <a href={href}>{children}</a>;
      if (EXTERNAL.test(href) || href.startsWith('//')) {
        return (
          <a href={href} target="_blank" rel="noopener noreferrer" className="inline-flex items-center gap-1">
            {children}
            <ExternalLink className="size-3 opacity-60" aria-hidden="true" />
          </a>
        );
      }
      // Enlace interno: navega dentro de la SPA. Los relativos se resuelven contra la ruta actual.
      const base = pathname.endsWith('/') ? pathname : `${pathname}/`;
      const u = new URL(href, `http://x${base}`);
      const resolved = href.startsWith('/') ? href : u.pathname + u.search + u.hash;
      return <Link to={resolved}>{children}</Link>;
    },
  };

  return (
    <div className={cn('prose prose-wiki max-w-none dark:prose-invert', className)} data-markdown>
      <ReactMarkdown remarkPlugins={remarkPlugins} rehypePlugins={rehypePlugins} components={components}>
        {source}
      </ReactMarkdown>
    </div>
  );
}
