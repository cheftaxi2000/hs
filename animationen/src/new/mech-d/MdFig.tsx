import type { ReactNode } from 'react';
import { M } from '../../components/Tex';
import { W, type P2, type Scene } from './kit';
import './mechd.css';

const pts = (ps: P2[]) => ps.map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`).join(' ');

/** Zeichnet eine Szene (viewBox 400 × h) mit KaTeX-Beschriftungen darüber. */
export function MdFig({ scene, h, label, onPoint }: {
  scene: Scene; h: number; label?: string;
  /** Zeigen/Ziehen in der Zeichnung (viewBox-Koordinaten). */
  onPoint?: (x: number, y: number) => void;
}) {
  const data = Object.fromEntries(Object.entries(scene.data).map(([k, v]) => [`data-${k.toLowerCase()}`, v.toFixed(4)]));
  const move = (e: React.PointerEvent<SVGSVGElement>) => {
    const r = e.currentTarget.getBoundingClientRect();
    onPoint!(((e.clientX - r.left) / r.width) * W, ((e.clientY - r.top) / r.height) * h);
  };
  return (
    <div className="anim-fig md-fig" {...data}>
      <svg viewBox={`0 0 ${W} ${h}`} preserveAspectRatio="xMidYMid meet" role="img" aria-label={label}
        className={onPoint ? 'md-drag' : undefined}
        onPointerDown={onPoint && ((e) => { e.currentTarget.setPointerCapture(e.pointerId); move(e); })}
        onPointerMove={onPoint && ((e) => { if (e.currentTarget.hasPointerCapture(e.pointerId)) move(e); })}>
        {scene.shapes.map((s) => {
          const o = s.o ?? 1;
          if (o <= 0.01) return null;
          switch (s.kind) {
            case 'line': return <line key={s.key} className={s.cls} x1={s.pts[0][0]} y1={s.pts[0][1]} x2={s.pts[1][0]} y2={s.pts[1][1]} opacity={o} />;
            case 'polyline': return <polyline key={s.key} className={s.cls} points={pts(s.pts)} opacity={o} />;
            case 'polygon': return <polygon key={s.key} className={s.cls} points={pts(s.pts)} opacity={o} />;
            case 'circle': return <circle key={s.key} className={s.cls} cx={s.pts[0][0]} cy={s.pts[0][1]} r={s.r ?? 4} opacity={o} />;
          }
        })}
      </svg>
      {scene.labels.map((l) => (
        <div key={l.key} className={`anim-label ink-${l.ink}${l.box ? ' abox' : ''}`} data-anchor={l.anchor} data-key={l.key}
          style={{ left: `${(l.at[0] / W) * 100}%`, top: `${(l.at[1] / h) * 100}%`, opacity: l.o }}>
          {l.rows ? l.rows.map((r, k) => <div key={k} className={`row ink-${r.ink}`}><M>{r.tex}</M></div>) : <M>{l.tex}</M>}
        </div>
      ))}
    </div>
  );
}

/** Rahmen der interaktiven Figuren: Zeichnung, darunter Bedienung und die Zahlen dazu. */
export function Interactive({ children, controls, caption }: { children: ReactNode; controls: ReactNode; caption?: ReactNode }) {
  return (
    <figure className="vdemo md-inter">
      {children}
      <div className="md-ctl">{controls}</div>
      {caption && <figcaption className="vdemo-readout md-read">{caption}</figcaption>}
    </figure>
  );
}

export function Slider({ name, value, min, max, step, onChange, text }: {
  name: ReactNode; value: number; min: number; max: number; step: number; onChange: (v: number) => void; text: string;
}) {
  return (
    <label className="slider md-slider">
      <span>{name}</span>
      <input type="range" min={min} max={max} step={step} value={value} onChange={(e) => onChange(Number(e.target.value))} />
      <span className="val"><M>{text}</M></span>
    </label>
  );
}

export function Chips<K extends string>({ options, value, onChange, label }: {
  options: readonly { key: K; text: ReactNode }[]; value: K; onChange: (k: K) => void; label: string;
}) {
  return (
    <div className="md-chips" role="group" aria-label={label}>
      {options.map((o) => (
        <button key={o.key} type="button" className="kf-chip" aria-pressed={value === o.key} onClick={() => onChange(o.key)}>{o.text}</button>
      ))}
    </div>
  );
}
