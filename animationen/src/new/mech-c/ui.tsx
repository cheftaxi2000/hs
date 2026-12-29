/** Bedienelemente und Hilfen der Figuren von mech-c. */
import { useRef, type ReactNode, type RefObject } from 'react';
import { M } from '../../components/Tex';
import type { P2 } from '../../viz/anim/geometry';
import { useReducedMotion } from '../../viz/figUtils';
import { svgPoint } from '../../viz/force/K7Svg';
import { useTicker } from '../../viz/force/lpDraw';
import '../../viz/force/force.css';
import '../../viz/force/K7.css';
import './mc.css';

export const tex = String.raw;

export function Slider({ label, min, max, step, value, onChange, show }: { label: ReactNode; min: number; max: number; step: number; value: number; onChange: (v: number) => void; show: ReactNode }) {
  return <label className="slider mc-slider"><span>{label}</span><input type="range" min={min} max={max} step={step} value={value} onChange={(e) => onChange(Number(e.target.value))} /><span className="val">{show}</span></label>;
}

export function Chips<K extends string>({ items, value, onPick, label }: { items: { id: K; label: ReactNode }[]; value: K; onPick: (k: K) => void; label: string }) {
  return <div className="v-presets mc-chips" role="group" aria-label={label}>{items.map((it) => <button key={it.id} type="button" aria-pressed={value === it.id} onClick={() => onPick(it.id)}>{it.label}</button>)}</div>;
}

/** Vorzeichenbehaftete Leistungsbalken um eine Nulllinie. `v` in Einheiten, `max` = voller Ausschlag. */
export function PowerBars({ rows, max }: { rows: { key: string; tex: string; v: number; show: string; total?: boolean }[]; max: number }) {
  return (
    <div className="mc-pow">
      {rows.map((r) => {
        const w = Math.min(50, (Math.abs(r.v) / max) * 50);
        const cls = Math.abs(r.v) < 1e-9 ? 'zero' : r.v > 0 ? 'pos' : 'neg';
        return (
          <div key={r.key} className={`mc-pow-row${r.total ? ' total' : ''}`}>
            <span className="nm"><M>{r.tex}</M></span>
            <span className="tr"><i className={cls} style={r.v >= 0 ? { left: '50%', width: `${w}%` } : { right: '50%', width: `${w}%` }} /></span>
            <span className="vl"><M>{r.show}</M></span>
          </div>
        );
      })}
    </div>
  );
}

/** Ziehen an Punkten einer Szene: `hit` liefert den Index des getroffenen Griffs oder null, `move` setzt ihn. */
export function useDrag(W: number, H: number, hit: (p: P2) => number | null, move: (i: number, p: P2) => void) {
  const svgRef = useRef<SVGSVGElement>(null);
  const active = useRef<number | null>(null);
  const handlers = {
    onPointerDown: (e: React.PointerEvent) => {
      const i = hit(svgPoint(svgRef.current!, W, H, e));
      active.current = i;
      if (i !== null) { e.preventDefault(); (e.target as Element).setPointerCapture?.(e.pointerId); }
    },
    onPointerMove: (e: React.PointerEvent) => { if (active.current !== null) move(active.current, svgPoint(svgRef.current!, W, H, e)); },
    onPointerUp: () => { active.current = null; },
  };
  return { svgRef, handlers };
}
export const nearest = (p: P2, pts: P2[], radius = 28): number | null => {
  let best = radius, k: number | null = null;
  pts.forEach((q, i) => { const d = Math.hypot(q[0] - p[0], q[1] - p[1]); if (d < best) { best = d; k = i; } });
  return k;
};

/**
 * Langsames Hin und Her einer gedachten Bewegung, d ∈ [0, 1]; steht, solange die Figur nicht sichtbar ist.
 * Bei «weniger Bewegung» bleibt die ausgelenkte Lage (d = 1) stehen.
 */
export function useWobble(ref: RefObject<Element | null>, period = 3.2): number {
  const reduced = useReducedMotion();
  const t = useTicker(ref, true, 1);
  return reduced ? 1 : (1 - Math.cos((2 * Math.PI * t) / period)) / 2;
}
