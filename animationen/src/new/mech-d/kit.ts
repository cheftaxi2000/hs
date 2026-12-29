/**
 * Kleiner Zeichenbaukasten der Gruppe mech-d: reine Szenen (wie viz/anim/scene.ts), aber mit frei wählbarer Höhe
 * (die viewBox ist immer 400 breit). Koordinaten sind Bildschirmkoordinaten (y nach unten).
 */
import type { P2 } from '../../viz/anim/geometry';
import { W, arrowHead, labelBox, type Anchor, type Ink, type Scene, type SceneLabel, type Shape } from '../../viz/anim/scene';

export { W };
export type { P2, Scene };
export const DEG = Math.PI / 180;

/** Punkt b von a aus im Abstand l unter dem mathematischen Winkel w (gegen den Uhrzeigersinn, y nach oben). */
export const polar = (a: P2, w: number, l: number): P2 => [a[0] + l * Math.cos(w), a[1] - l * Math.sin(w)];
export const add = (a: P2, b: P2): P2 => [a[0] + b[0], a[1] + b[1]];
export const sub = (a: P2, b: P2): P2 => [a[0] - b[0], a[1] - b[1]];
export const mul = (a: P2, k: number): P2 => [a[0] * k, a[1] * k];
export const len = (a: P2) => Math.hypot(a[0], a[1]);
export const unit = (a: P2): P2 => { const l = len(a) || 1; return [a[0] / l, a[1] / l]; };
export const mid = (a: P2, b: P2): P2 => [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2];
export const lerp2 = (a: P2, b: P2, s: number): P2 => [a[0] + (b[0] - a[0]) * s, a[1] + (b[1] - a[1]) * s];

/** Ink-Klassen der Beschriftungen (styles.css kennt neben den Szenen-Farben auch `force`). */
export type MInk = Ink | 'force';

export interface ArrowOpts { o?: number; head?: number; grow?: number }

export function builder(H: number) {
  const shapes: Shape[] = [];
  const labels: SceneLabel[] = [];
  const shape = (key: string, kind: Shape['kind'], cls: string, pts: P2[], o = 1, r?: number) => { shapes.push({ key, kind, cls, pts, o, r }); };
  const line = (key: string, a: P2, b: P2, cls: string, o = 1) => shape(key, 'line', cls, [a, b], o);
  const poly = (key: string, pts: P2[], cls: string, o = 1) => shape(key, 'polyline', cls, pts, o);
  const polygon = (key: string, pts: P2[], cls: string, o = 1) => shape(key, 'polygon', cls, pts, o);
  const circle = (key: string, c: P2, r: number, cls: string, o = 1) => shape(key, 'circle', cls, [c], o, r);
  /** Pfeil von a nach b; `cls` färbt den Schaft, `<erste Klasse>-head` die Spitze. `grow` 0…1 lässt ihn wachsen. */
  const arrow = (key: string, a: P2, b: P2, cls: string, { o = 1, head = 9, grow = 1 }: ArrowOpts = {}) => {
    const e = lerp2(a, b, grow);
    const d = len(sub(e, a));
    if (o <= 0.01 || d < 2) return;
    const s = Math.min(head, 0.6 * d);
    const u = unit(sub(e, a));
    line(key, a, sub(e, mul(u, 0.72 * s)), cls, o);
    polygon(key + '-h', arrowHead(a, e, s), cls.split(' ')[0] + '-head', o);
  };
  /** Kreisbogen um c von Winkel a0 bis a1 (mathematisch, Radiant); mit Pfeilspitze am Ende, wenn `headCls`. */
  const arc = (key: string, c: P2, r: number, a0: number, a1: number, cls: string, { o = 1, headCls = '', head = 8 } = {}) => {
    if (o <= 0.01 || Math.abs(a1 - a0) < 1e-3) return;
    const n = Math.max(2, Math.ceil(Math.abs(a1 - a0) / 0.1));
    const pts = Array.from({ length: n + 1 }, (_, i) => polar(c, a0 + ((a1 - a0) * i) / n, r));
    if (headCls) {
      const end = pts[n], d = a1 > a0 ? 1 : -1;
      const tang: P2 = [-Math.sin(a1) * d, -Math.cos(a1) * d];
      polygon(key + '-h', arrowHead(sub(end, tang), add(end, mul(tang, head * 0.6)), head), headCls, o);
    }
    poly(key, pts, cls, o);
  };
  /** Boden/Wand: Linie a→b mit Schraffur auf der Seite `side` (Einheitsvektor, in den Untergrund). */
  const ground = (key: string, a: P2, b: P2, side: P2, o = 1) => {
    line(key, a, b, 'md-ground', o);
    const d = sub(b, a), l = len(d), u = unit(d);
    const n = Math.max(2, Math.floor(l / 9));
    for (let i = 0; i < n; i++) {
      const p = add(a, mul(u, ((i + 0.7) * l) / n));
      line(`${key}-h${i}`, p, add(p, add(mul(side, 7), mul(u, -6))), 'md-hatch', o);
    }
  };
  const label = (key: string, at: P2, tex: string, ink: MInk = 'fg', anchor: Anchor = 'c', o = 1, extra: Partial<SceneLabel> = {}) => {
    labels.push({ key, at, tex, ink: ink as Ink, anchor, o, ...extra });
  };
  const box = (key: string, at: P2, rows: { tex: string; ink?: MInk }[], anchor: Anchor = 'tl', o = 1) =>
    label(key, at, '', 'fg', anchor, o, { box: true, rows: rows.map((r) => ({ tex: r.tex, ink: (r.ink ?? 'fg') as Ink })) });
  const clamp = (l: SceneLabel): SceneLabel => {
    const b = labelBox(forEstimate(l)), P = 2;
    const dx = b.x0 < P ? P - b.x0 : b.x1 > W - P ? W - P - b.x1 : 0;
    const dy = b.y0 < P ? P - b.y0 : b.y1 > H - P ? H - P - b.y1 : 0;
    return dx || dy ? { ...l, at: [l.at[0] + dx, l.at[1] + dy] } : l;
  };
  return {
    shape, line, poly, polygon, circle, arrow, arc, ground, label, box,
    finish: (data: Record<string, number> = {}): Scene => ({ shapes, labels: labels.filter((l) => l.o > 0.02).map(clamp), data }),
  };
}

/** texWidth zählt \mathrm und \approx als Buchstabenfolgen mit; für die Breitenschätzung entfernen. */
export function forEstimate(l: SceneLabel): SceneLabel {
  const f = (t: string) => t.replace(/\\mathrm\s*/g, '').replace(/\\approx/g, '=');
  return { ...l, tex: f(l.tex), rows: l.rows?.map((r) => ({ ...r, tex: f(r.tex) })) };
}

/** Deutsche Zahl für TeX: Dezimalkomma, kein «−0,00». */
export function num(x: number, digits = 2): string {
  const s = (Math.abs(x) < 0.5 * 10 ** -digits ? 0 : x).toFixed(digits);
  return s.replace('.', '{,}');
}
