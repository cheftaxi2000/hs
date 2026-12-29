/** Gemeinsame Bedienelemente der Figuren zu Analysis, Wochen 8 bis 14. */
import { useRef, useState, type ReactNode } from 'react';
import { M } from '../../components/Tex';
import { fmtNum } from '../../i18n';
import { useRaf } from '../../viz/chem/useFrames';
import { useInView } from '../../viz/figUtils';
import type { Role } from '../../viz/plot/Plot';
import type { Range } from '../../viz/plot/plotMath';
import { useFigureHeight } from '../../viz/useNarrow';
import './anab.css';

export const t = String.raw;
/** Zahl als TeX mit Dezimalkomma. */
export const num = (x: number, d = 2) => fmtNum(x, d, 'de', true);
export const R = (r: string) => r as Role;
/** viewBox mit gleichem Massstab in x und y: k Einheiten pro Längeneinheit (Plot hat 14 Rand). */
export const dims = (x: Range, y: Range, k: number) => ({ w: Math.round(28 + k * (x[1] - x[0])), h: Math.round(28 + k * (y[1] - y[0])) });

/**
 * viewBox auf dem Handy auf 360 verkleinern: So bleiben Achsenzahlen und Beschriftungen lesbar.
 * `minH` hält flache Schaubilder hoch genug.
 */
export function useSize() {
  const narrow = useFigureHeight(0, 1) === 1;
  return ({ w, h }: { w: number; h: number }, minH = 0) => (
    narrow && w > 360 ? { w: 360, h: Math.max(minH, Math.round(28 + (h - 28) * (332 / (w - 28)))) } : { w, h }
  );
}

export function Slider({ tex, value, min, max, step, onChange, show, aria }: {
  tex: string; value: number; min: number; max: number; step: number; onChange: (v: number) => void; show: string; aria: string;
}) {
  return (
    <label className="slider anab-slider">
      <span><M>{tex}</M></span>
      <input type="range" min={min} max={max} step={step} value={value} onChange={(e) => onChange(Number(e.target.value))} aria-label={aria} />
      <span className="val"><M>{show}</M></span>
    </label>
  );
}

/**
 * Abspielen eines Reglers: läuft nur auf Knopfdruck, hält an, wenn die Figur aus dem Bild ist, und am Ende.
 * `speed` in Einheiten pro Sekunde. Steht der Regler am Ende, beginnt «Abspielen» wieder vorn.
 */
export function usePlayer(value: number, set: (v: number) => void, min: number, max: number, speed: number) {
  const [on, setOn] = useState(false);
  const ref = useRef<HTMLElement>(null);
  const inView = useInView(ref);
  const exact = useRef(value);
  useRaf((dt) => {
    const v = Math.min(max, exact.current + speed * dt);
    exact.current = v;
    set(v);
    if (v >= max) setOn(false);
  }, on && inView);
  const toggle = () => {
    if (!on) { exact.current = value >= max - 1e-9 ? min : value; set(exact.current); }
    setOn(!on);
  };
  return { on, ref, toggle, stop: () => setOn(false) };
}

export function PlayButton({ on, toggle, children }: { on: boolean; toggle: () => void; children?: ReactNode }) {
  return <button type="button" className="motion-btn anab-play" onClick={toggle}>{on ? 'Anhalten' : children ?? 'Abspielen'}</button>;
}

/** Auswahl zwischen wenigen Möglichkeiten. */
export function Choice<T extends string | number>({ options, value, onChange, aria }: { options: { v: T; label: ReactNode }[]; value: T; onChange: (v: T) => void; aria: string }) {
  return (
    <div className="v-presets" role="group" aria-label={aria}>
      {options.map((o) => <button key={o.v} type="button" aria-pressed={o.v === value} onClick={() => onChange(o.v)}>{o.label}</button>)}
    </div>
  );
}
