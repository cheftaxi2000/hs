import { Fragment } from 'react';
import { M } from './components/Tex';

/** Titel ohne Formelzeichen, für Fenstertitel und Vorlesehilfen. */
export const plain = (text: string) => text.replace(/\\frac\{([^{}]*)\}\{([^{}]*)\}/g, '$1/$2').replace(/[$\\]/g, '');

/** Text mit Formeln zwischen $…$. Satzzeichen direkt nach einer Formel bleiben an ihr hängen. */
export function Rich({ text }: { text: string }) {
  const parts = text.split('$');
  const out = [];
  for (let i = 0; i < parts.length; i++) {
    if (i % 2 === 0) { if (parts[i]) out.push(<Fragment key={i}>{parts[i]}</Fragment>); continue; }
    const p = /^[.,;:!?)»]+/.exec(parts[i + 1] ?? '')?.[0];
    if (p) parts[i + 1] = parts[i + 1].slice(p.length);
    out.push(<M key={i} p={p}>{parts[i]}</M>);
  }
  return <>{out}</>;
}
