/** Zeichenhilfen innerhalb eines <Plot>. */
import { PLabel, usePlot, type Role } from '../../viz/plot/Plot';
import type { P2 } from './math';

/** Eigene Achsenmarken (z. B. π, 2π). */
export function Marks({ x = [], y = [] }: { x?: [number, string][]; y?: [number, string][] }) {
  const f = usePlot();
  const X0 = f.sx(Math.min(Math.max(0, f.x[0]), f.x[1])), Y0 = f.sy(Math.min(Math.max(0, f.y[0]), f.y[1]));
  return (
    <>
      <g className="pl-ticks">
        {x.map(([v]) => <line key={`x${v}`} x1={f.sx(v)} x2={f.sx(v)} y1={Y0 - 4} y2={Y0 + 4} />)}
        {y.map(([v]) => <line key={`y${v}`} y1={f.sy(v)} y2={f.sy(v)} x1={X0 - 4} x2={X0 + 4} />)}
      </g>
      {x.map(([v, tex]) => <PLabel key={`lx${v}`} x={v} y={Math.min(Math.max(0, f.y[0]), f.y[1])} dy={15} dx={v === 0 ? -5 : 0} anchor={v === 0 ? 'r' : 'c'} tex={tex} role="muted" small />)}
      {y.map(([v, tex]) => <PLabel key={`ly${v}`} x={Math.min(Math.max(0, f.x[0]), f.x[1])} y={v} dx={-7} anchor="r" tex={tex} role="muted" small />)}
    </>
  );
}

/** Gefülltes Vieleck in Plotkoordinaten (Rechtecke, Flächen unter Kurven). */
export function Area({ pts, role, cls = '', o }: { pts: readonly P2[]; role: Role; cls?: string; o?: number }) {
  const f = usePlot();
  return <polygon className={`pl-curve filled pl-${role} ${cls}`} style={o === undefined ? undefined : { opacity: o }}
    points={pts.map((p) => `${f.sx(p[0]).toFixed(2)},${f.sy(p[1]).toFixed(2)}`).join(' ')} />;
}
export const rect = (x0: number, x1: number, y0: number, y1: number): P2[] => [[x0, y0], [x1, y0], [x1, y1], [x0, y1]];

/** Rad mit Speichen, um den Winkel `turn` (im Uhrzeigersinn) gedreht. */
export function Wheel({ c, r, turn, o = 1 }: { c: P2; r: number; turn: number; o?: number }) {
  const f = usePlot();
  const R = f.sx(c[0] + r) - f.sx(c[0]), cx = f.sx(c[0]), cy = f.sy(c[1]);
  return (
    <g style={{ opacity: o }}>
      <circle className="pl-wheel" cx={cx} cy={cy} r={R} />
      {[0, 1, 2, 3, 4, 5].map((k) => {
        const a = turn + (k * Math.PI) / 3;
        return <line key={k} className="pl-spoke" x1={cx} y1={cy} x2={cx - R * Math.sin(a)} y2={cy + R * Math.cos(a)} />;
      })}
      <circle className="pl-dot pl-muted" cx={cx} cy={cy} r={2.8} />
    </g>
  );
}
