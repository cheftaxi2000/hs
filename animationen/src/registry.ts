/**
 * Alle Animationen der Galerie. Jede Gruppe besteht aus zwei Dateien in `groups/`:
 * `<name>.meta.ts` (Texte, `export const META: Meta[]`) und `<name>.figs.tsx`
 * (`export const FIGS: Record<string, ComponentType>`, Schlüssel = `Meta.id`). Siehe README.md.
 */
import { lazy, type ComponentType } from 'react';

export type Subject = 'mechanik' | 'analysis';

export interface Meta {
  /** URL-Teil, eindeutig; Mechanik beginnt mit `m-`, Analysis mit `a-`. */
  id: string;
  /** Kapitel (Mechanik) bzw. Woche (Analysis), 1 bis 14, wie im PDF-Skript. */
  chapter: number;
  title: string;
  /** Ein bis zwei Sätze: was man sieht und warum das wichtig ist. $…$ für Formeln. */
  lead: string;
  /** Zwei bis drei kurze Punkte «Darauf achten». $…$ für Formeln. */
  look?: string[];
  /** Die eine Formel, um die es geht (TeX ohne $). */
  formula?: string;
  /** `schritt`: Animation in Schritten; `interaktiv`: Regler oder Ziehen. */
  kind: 'schritt' | 'interaktiv';
}

export const SUBJECTS: Record<Subject, { name: string; unit: string; pdf: string; note?: string; chapters: string[] }> = {
  mechanik: {
    name: 'Mechanik 1', unit: 'Kapitel', pdf: '../mechanik1/Mechanik1_Lernskript.pdf',
    note: 'Vektoren sind wie in der Vorlesung unterstrichen; im PDF-Skript stehen sie fett.',
    chapters: [
      'Bewegung eines materiellen Punktes', 'Geschwindigkeit', 'Kinematik starrer Körper', 'Kräfte', 'Leistung',
      'Äquivalenz und Reduktion von Kräftegruppen', 'Parallele Kräfte und Schwerpunkt', 'Ruhelage und Gleichgewicht',
      'Lagerbindungen und Lagerkräfte', 'Statik der Systeme', 'Statisch bestimmte Fachwerke', 'Reibung', 'Seilstatik', 'Beanspruchung',
    ],
  },
  analysis: {
    name: 'Analysis 1', unit: 'Woche', pdf: '../analysis1/Analysis1_Lernskript.pdf',
    chapters: [
      'Folgen, Reihen und Grenzwerte', 'Funktionen, Grenzwerte und Stetigkeit', 'Zwischenwertsatz, Umkehrfunktionen, Asymptoten',
      'Die Ableitung', 'Fehlerrechnung, Extremwerte, komplexe Zahlen', 'Polarform, Eulerformel und Wurzeln',
      'Polynome, Exponentialfunktion, Grössenordnungen', 'Kurvendiskussion und ebene Kurven', 'Krümmung und bestimmtes Integral',
      'Integrationsmethoden', 'Flächen, Bogenlängen und Potenzreihen', 'Taylorpolynome und Taylorreihen',
      'Volumen, Oberflächen, Schwerpunkte, Trägheitsmomente', 'Uneigentliche Integrale',
    ],
  },
};

export interface Item extends Meta { subject: Subject; Figure: ComponentType }

const metas = import.meta.glob<{ META: Meta[] }>('./groups/*.meta.ts', { eager: true });
const figs = import.meta.glob<{ FIGS: Record<string, ComponentType> }>('./groups/*.figs.tsx');

export const ITEMS: Item[] = Object.keys(metas).sort().flatMap((path) => {
  const load = figs[path.replace('.meta.ts', '.figs.tsx')];
  return metas[path].META.map((m): Item => ({
    ...m,
    subject: m.id.startsWith('a-') ? 'analysis' : 'mechanik',
    Figure: lazy(async () => {
      const F = (await load()).FIGS[m.id];
      return { default: F ?? (() => null) };
    }),
  }));
}).sort((a, b) => a.chapter - b.chapter);

export const itemsOf = (s: Subject) => ITEMS.filter((i) => i.subject === s);
