# Animationen

Galerie unter `/hs/animationen/`. React + Vite; wird beim Deployment gebaut (`.github/workflows/pages.yml`).

```bash
npm install
npm run dev
```

```bash
npm test
npm run build
```

## Aufbau

- `src/registry.ts`: Fächer, Kapitel, Typ `Meta`.
- `src/groups/<name>.meta.ts`: Texte (`export const META: Meta[]`). Reihenfolge im Array = Reihenfolge auf der Seite.
- `src/groups/<name>.figs.tsx`: Figuren (`export const FIGS: Record<string, ComponentType>`, Schlüssel = `id`).
- `src/viz`, `src/physics`, `src/analysis`, `src/components`: Figurenbibliothek aus dem Mechanik-Lab (`cheftaxi2000/mech1`).
- `src/new`: Figuren, die nur hier existieren.
- `public/thumbs/<id>.webp`: Vorschaubilder (`node scripts/thumbs.mjs`).

## Regeln

- Deutsch, Schweizer Rechtschreibung (ss), Dezimalkomma. Alle Mathematik mit KaTeX.
- Jede gezeigte Formel ist durch einen Test belegt oder in der Animation hergeleitet.
- Farben: x blau, y gelb, z grün, ρ türkis, Winkel violett, Punkte rot.
