/** Woche 13: Rotationskörper aus Scheiben und aus Schalen (3D). */
import { Line } from '@react-three/drei';
import { useEffect, useMemo } from 'react';
import * as THREE from 'three';
import { M } from '../../components/Tex';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { Scene } from '../../viz/Scene';
import { Arrow, C, Label } from '../../viz/primitives';
import { DISK_V, SHELL_V, diskSum, disks, lin, seg, shellF, shellSum, shells, smooth, unroll } from './math';
import { num, t } from './ui';

type P3 = [number, number, number];
const TAU = 2 * Math.PI;
const BLUE = C.x, LIGHT = '#8fb4f5', TEAL = C.rho, RED = C.point, INK = '#1c2230';

/** Netz aus einer Parameterfläche (u, v) ∈ [0, 1]². */
function patch(fn: (u: number, v: number) => P3, nu: number, nv: number): THREE.BufferGeometry {
  const pos: number[] = [], idx: number[] = [];
  for (let i = 0; i <= nu; i++) for (let j = 0; j <= nv; j++) pos.push(...fn(i / nu, j / nv));
  for (let i = 0; i < nu; i++) for (let j = 0; j < nv; j++) {
    const a = i * (nv + 1) + j, b = a + nv + 1;
    idx.push(a, b, a + 1, b, b + 1, a + 1);
  }
  const g = new THREE.BufferGeometry();
  g.setAttribute('position', new THREE.Float32BufferAttribute(pos, 3));
  g.setIndex(idx);
  g.computeVertexNormals();
  return g;
}

function Surf({ fn, nu = 48, nv = 64, color, o = 1, dep }: { fn: (u: number, v: number) => P3; nu?: number; nv?: number; color: string; o?: number; dep: string }) {
  // `dep` beschreibt alle Grössen, von denen fn abhängt
  // eslint-disable-next-line react-hooks/exhaustive-deps
  const geo = useMemo(() => patch(fn, nu, nv), [dep]);
  useEffect(() => () => geo.dispose(), [geo]);
  if (o <= 0.01) return null;
  return (
    <mesh geometry={geo} renderOrder={o < 1 ? 2 : 0}>
      <meshLambertMaterial color={color} side={THREE.DoubleSide} transparent={o < 1} opacity={o} depthWrite={o >= 1} polygonOffset polygonOffsetFactor={1} polygonOffsetUnits={1} />
    </mesh>
  );
}

const Lights = () => <><ambientLight intensity={2} /><directionalLight position={[2, -5, 4]} intensity={1.5} /></>;
const L = ({ pts, color = INK, w = 1.6, o = 1, dashed }: { pts: P3[]; color?: string; w?: number; o?: number; dashed?: boolean }) =>
  <Line points={pts} color={color} lineWidth={w} transparent={o < 1} opacity={o} dashed={dashed} dashSize={0.12} gapSize={0.09} />;

/* ================================================================ Scheiben: y = √x um die x-Achse */
const X = (x: number) => x - 2;
/** Punkt des Körpers: Stelle x, Abstand r von der Achse, Drehwinkel a (0 = oben). */
const rot = (x: number, r: number, a: number): P3 => [X(x), -r * Math.sin(a), r * Math.cos(a)];
const ring = (x: number, r: number, to = TAU): P3[] => lin(0, to, 72).map((a) => rot(x, r, a));
const profile = (a: number): P3[] => lin(0, 1, 60).map((s) => rot(4 * s * s, 2 * s, a));

const DISK_STEPS: AnimStep[] = [
  { ms: 1600, holdMs: 2400, caption: <>Die Fläche unter <M>{t`f(x)=\sqrt{x}`}</M> zwischen <M>0</M> und <M p=".">4</M></> },
  { ms: 3200, holdMs: 2000, caption: <>Sie rotiert um die <M>x</M>-Achse. Jeder Punkt des Graphen beschreibt einen Kreis mit Radius <M p=".">f(x)</M></> },
  { ms: 2200, holdMs: 3000, caption: <>Eine dünne Schicht senkrecht zur Achse ist fast ein flacher Zylinder: Radius <M p=",">f(x)</M> Dicke <M p=".">{t`\Delta x`}</M></> },
  { ms: 4800, holdMs: 2400, caption: <>Viele Scheiben füllen den Körper von innen. Je dünner sie sind, desto weniger fehlt.</> },
  { ms: 1600, holdMs: 2000, caption: <>Im Grenzwert wird aus der Summe ein Integral, hier <M p=".">{t`8\pi`}</M></> },
];

export function DiskSteps() {
  return (
    <StepPlayer steps={DISK_STEPS} label="Rotationskörper aus Scheiben">
      {(step, tt) => <DiskFrame step={step} tt={tt} />}
    </StepPlayer>
  );
}

function DiskFrame({ step, tt }: { step: number; tt: number }) {
  const sweep = step === 0 ? 0 : step === 1 ? TAU * smooth(seg(tt, 0.05, 0.95)) : TAU;
  const n = step !== 3 ? 0 : tt < 0.5 ? 8 : tt < 0.75 ? 16 : 32;
  const shown = step === 3 ? Math.min(n, Math.ceil(seg(tt, 0, 0.4) * 8 * (n / 8) + (tt >= 0.5 ? n : 0))) : 0;
  const surfO = step === 1 ? 0.62 : step === 2 ? 0.16 : step === 3 ? 0.14 : step === 4 ? 0.25 + 0.75 * smooth(tt) : 0;
  const slice = step === 2 ? smooth(seg(tt, 0, 0.6)) : 0;
  const one = { x0: 2.25, dx: 0.5, r: 1.5 };
  const eq = step === 0 ? t`y=f(x)=\sqrt{x},\qquad 0\le x\le 4`
    : step === 1 ? t`\text{Radius des Kreises bei }x:\quad f(x)=\sqrt{x}`
      : step === 2 ? t`\Delta V=\pi\,f(x)^2\,\Delta x=\pi\cdot 1{,}5^2\cdot 0{,}5\approx ${num(Math.PI * 1.125)}`
        : step === 3 ? t`n=${n}:\quad \sum \pi\,f(x_k)^2\,\Delta x=${num(diskSum(n))}`
          : t`V=\pi\int_0^4 f(x)^2\,\dd x=\pi\int_0^4 x\,\dd x=8\pi\approx ${num(DISK_V)}`;
  return (
    <div className="anab-3d">
      <div className="anab-3d-wrap">
        <Scene camera={[3.1, -7.6, 3.4]} target={[0.15, 0, 0.25]}>
          <Lights />
          <Arrow from={[-2.55, 0, 0]} to={[2.95, 0, 0]} color={INK} width={1.4} />
          <Arrow from={[-2, 0, -2.25]} to={[-2, 0, 2.55]} color={INK} width={1.4} />
          <Label at={[3.12, 0, -0.04]}>x</Label>
          <Label at={[-2, 0, 2.78]}>y</Label>
          {/* rotierende Fläche */}
          {step <= 1 && <>
            <Surf dep={`a${sweep}`} nu={48} nv={2} color={BLUE} o={0.55} fn={(u, v) => rot(4 * u * u, 2 * u * v, sweep)} />
            <L pts={profile(sweep)} color={BLUE} w={3.5} />
            <L pts={[rot(4, 0, sweep), rot(4, 2, sweep)]} color={BLUE} w={2} />
          </>}
          {step === 0 && <Label at={[0.3, 0, 2.05]} color={BLUE}>f(x)</Label>}
          {step === 1 && <L pts={profile(0)} color={BLUE} w={2} />}
          {/* Mantelfläche */}
          {sweep > 0.02 && <Surf dep={`s${sweep}`} color={LIGHT} o={surfO} fn={(u, v) => rot(4 * u * u, 2 * u, sweep * v)} />}
          {step >= 1 && sweep > 0.02 && <><L pts={ring(4, 2, sweep)} color={BLUE} w={1.6} /><L pts={ring(1, 1, sweep)} color={BLUE} w={1} o={0.5} /></>}
          {step >= 2 && <><L pts={profile(0)} color={BLUE} w={1.6} o={0.7} /><L pts={profile(Math.PI)} color={BLUE} w={1.6} o={0.7} /></>}
          {step === 4 && <Surf dep="cap" nu={1} color={LIGHT} o={surfO} fn={(u, v) => rot(4, 2 * u, TAU * v)} />}
          {/* eine Scheibe */}
          {step === 2 && <group position={[0, 0, 2.4 * (1 - slice)]}>
            <Disk x0={one.x0} dx={one.dx} r={one.r} color={TEAL} />
            {tt > 0.65 && <>
              {/* Radius auf der sichtbaren Stirnfläche */}
              <L pts={[rot(one.x0 + one.dx + 0.02, 0, 0), rot(one.x0 + one.dx + 0.02, one.r, 0)]} color={RED} w={3.5} />
              <Label at={[X(one.x0 + one.dx) + 0.5, -0.25, 0.72]} color={RED}>f(x)</Label>
              <L pts={[rot(one.x0, one.r + 0.22, 0), rot(one.x0 + one.dx, one.r + 0.22, 0)]} color={RED} w={3} />
              <Label at={rot(one.x0 + one.dx / 2, one.r + 0.52, 0)} color={RED}>Δx</Label>
            </>}
          </group>}
          {/* viele Scheiben */}
          {step === 3 && disks(n).slice(0, Math.max(1, shown)).map((d, i) => d.r > 0 && <Disk key={`${n}-${i}`} x0={d.x0} dx={d.dx} r={d.r} color={i % 2 ? TEAL : '#3fb8ac'} />)}
        </Scene>
      </div>
      <div className="anab-3d-eq"><M>{eq}</M></div>
    </div>
  );
}

function Disk({ x0, dx, r, color }: { x0: number; dx: number; r: number; color: string }) {
  return (
    <group>
      <mesh position={[X(x0 + dx / 2), 0, 0]} rotation={[0, 0, -Math.PI / 2]}>
        <cylinderGeometry args={[r, r, dx, 64]} />
        <meshLambertMaterial color={color} polygonOffset polygonOffsetFactor={1} polygonOffsetUnits={1} />
      </mesh>
      <L pts={ring(x0, r)} color="#0b4f4a" w={1} />
      <L pts={ring(x0 + dx, r)} color="#0b4f4a" w={1} />
    </group>
  );
}

/* ================================================================ Schalen: y = 1,6 x (2 − x) um die y-Achse */
const Z0 = -0.6;
/** Punkt der (gebogenen) Platte: Radius r, Aufrollgrad beta, Bogenlänge u, Versatz s quer zur Wand, Höhe z. */
function wall(r: number, beta: number, u: number, s: number, z: number): P3 {
  const { p, n } = unroll(r, beta, u);
  return [p[0] + s * n[0], p[1] + s * n[1], z + Z0];
}

function Shell({ r, dx, h, beta = 1, from, to, color, o = 1, edge = '#0b4f4a' }: { r: number; dx: number; h: number; beta?: number; from: number; to: number; color: string; o?: number; edge?: string }) {
  if (to - from < 0.02) return null;
  const U = (v: number) => from + (to - from) * v;
  const dep = `${r} ${dx} ${h} ${beta} ${from} ${to}`;
  const a = dx / 2;
  const edgeAt = (s: number, z: number): P3[] => lin(from, to, 80).map((u) => wall(r, beta, u, s, z));
  return (
    <group>
      {[-a, a].map((s) => <Surf key={`w${s}`} dep={`w${s} ${dep}`} nu={80} nv={1} color={color} o={o} fn={(v, w) => wall(r, beta, U(v), s, h * w)} />)}
      {[0, h].map((z) => <Surf key={`t${z}`} dep={`t${z} ${dep}`} nu={80} nv={1} color={color} o={o} fn={(v, w) => wall(r, beta, U(v), -a + dx * w, z)} />)}
      {[from, to].map((u, i) => <Surf key={`e${i}`} dep={`e${i} ${dep}`} nu={1} nv={1} color={color} o={o} fn={(v, w) => wall(r, beta, u, -a + dx * v, h * w)} />)}
      {[-a, a].flatMap((s) => [0, h].map((z) => <L key={`${s} ${z}`} pts={edgeAt(s, z)} color={edge} w={1} o={o} />))}
      {Math.abs(to - from - TAU * r) > 0.01 || beta < 0.999 ? [from, to].map((u, i) => (
        <L key={`c${i}`} pts={[wall(r, beta, u, -a, 0), wall(r, beta, u, a, 0), wall(r, beta, u, a, h), wall(r, beta, u, -a, h), wall(r, beta, u, -a, 0)]} color={edge} w={1} o={o} />
      )) : null}
    </group>
  );
}

const R1 = 0.75, DX1 = 0.2, H1 = shellF(R1); // h = 1,5
const graphXZ = (): P3[] => lin(0, 2, 60).map((x) => [x, 0, shellF(x) + Z0]);

const SHELL_STEPS: AnimStep[] = [
  { ms: 1600, holdMs: 2400, caption: <>Die Fläche unter <M>{t`f(x)=1{,}6\,x\,(2-x)`}</M> soll um die <M>y</M>-Achse rotieren.</> },
  { ms: 2800, holdMs: 2200, caption: <>Ein schmaler Streifen im Abstand <M>x</M> von der Achse beschreibt ein dünnes Rohr, eine <b>Schale</b>.</> },
  { ms: 3400, holdMs: 3000, caption: <>Aufgeschnitten und abgerollt ist die Schale eine flache Platte: Länge <M p=",">{t`2\pi x`}</M> Höhe <M p=",">f(x)</M> Dicke <M p=".">{t`\Delta x`}</M></> },
  { ms: 3600, holdMs: 2600, caption: <>Ineinandergesteckte Schalen füllen den Körper. Im Schnitt sieht man wieder die Streifen.</> },
  { ms: 1400, holdMs: 2000, caption: <>Im Grenzwert: Umfang mal Höhe, integriert über den Radius.</> },
];

export function ShellSteps() {
  return (
    <StepPlayer steps={SHELL_STEPS} label="Rotationskörper aus zylindrischen Schalen">
      {(step, tt) => <ShellFrame step={step} tt={tt} />}
    </StepPlayer>
  );
}

function ShellFrame({ step, tt }: { step: number; tt: number }) {
  const N = 10;
  const sweep = step === 1 ? smooth(seg(tt, 0.15, 0.95)) : 1;
  const beta = step === 2 ? 1 - smooth(seg(tt, 0.05, 0.7)) : 1;
  const count = step === 3 ? Math.ceil(seg(tt, 0.02, 0.9) * N) : step === 4 ? N : 0;
  // Drehwinkel 0 liegt auf der positiven x-Achse; der Punkt u der Schale hat den Winkel u/r − π/2
  const start = (R1 * Math.PI) / 2;
  const list = shells(N);
  const solid = step === 4 ? smooth(tt) : 0;
  const eq = step === 0 ? t`y=f(x)=1{,}6\,x\,(2-x),\qquad 0\le x\le 2`
    : step === 1 ? t`x=0{,}75,\qquad f(x)=1{,}5,\qquad \Delta x=0{,}2`
      : step === 2 ? t`\Delta V=2\pi x\cdot f(x)\cdot\Delta x=2\pi\cdot 0{,}75\cdot 1{,}5\cdot 0{,}2\approx ${num(TAU * R1 * H1 * DX1)}`
        : step === 3 ? t`n=10:\quad \sum 2\pi x_k\,f(x_k)\,\Delta x=${num(shellSum(N))}`
          : t`V=2\pi\int_0^2 x\,f(x)\,\dd x=\tfrac{64}{15}\pi\approx ${num(SHELL_V)}`;
  const half = Math.PI * R1;
  return (
    <div className="anab-3d">
      <div className="anab-3d-wrap">
        <Scene camera={[3.6, -6.6, 4]} target={[0, -0.1, -0.05]}>
          <Lights />
          {beta > 0.6 && <>
            <Arrow from={[-2.3, 0, Z0]} to={[2.65, 0, Z0]} color={INK} width={1.4} />
            <Arrow from={[0, 0, Z0 - 0.3]} to={[0, 0, Z0 + 2.45]} color={INK} width={1.4} />
            <Label at={[2.82, 0, Z0]}>x</Label>
            <Label at={[0, 0, Z0 + 2.66]}>y</Label>
          </>}
          {step <= 1 && <>
            <Surf dep="region" nu={60} nv={1} color={BLUE} o={0.3} fn={(u, v) => [2 * u, 0, shellF(2 * u) * v + Z0]} />
            <L pts={graphXZ()} color={BLUE} w={3} />
          </>}
          {step === 0 && <Label at={[1.55, 0, Z0 + 1.75]} color={BLUE}>f(x)</Label>}
          {step === 1 && <>
            <Shell r={R1} dx={DX1} h={H1} from={start} to={start + TAU * R1 * sweep} color="#3fb8ac" o={sweep > 0.05 ? 0.85 : 1} />
            <Surf dep="strip" nu={1} nv={1} color={TEAL} fn={(u, v) => [R1 - DX1 / 2 + DX1 * u, 0, H1 * v + Z0]} />
            {sweep < 0.02 && <Label at={[R1, 0, Z0 - 0.22]} color={TEAL}>x</Label>}
          </>}
          {step === 2 && <>
            <Shell r={R1} dx={DX1} h={H1} beta={beta} from={-half} to={half} color="#3fb8ac" />
            {tt > 0.8 && <>
              <L pts={[[-half, -R1 - DX1, Z0 - 0.14], [half, -R1 - DX1, Z0 - 0.14]]} color={RED} w={2.5} />
              <Label at={[0, -R1 - DX1, Z0 - 0.4]} color={RED}>2πx</Label>
              <L pts={[[half + 0.16, -R1 - DX1 / 2, Z0], [half + 0.16, -R1 - DX1 / 2, Z0 + H1]]} color={RED} w={2.5} />
              <Label at={[half + 0.52, -R1 - DX1 / 2, Z0 + H1 / 2]} color={RED}>f(x)</Label>
              <L pts={[[-half - 0.1, -R1 - DX1 / 2, Z0 + H1], [-half - 0.1, -R1 + DX1 / 2, Z0 + H1]]} color={RED} w={4} />
              <Label at={[-half - 0.38, -R1, Z0 + H1 + 0.12]} color={RED}>Δx</Label>
            </>}
          </>}
          {count > 0 && list.slice(0, count).map((q, i) => (
            // Viertel vorne rechts ausgeschnitten: Winkel 0° bis 270°
            <Shell key={i} r={q.x} dx={q.dx} h={q.h} from={(q.x * Math.PI) / 2} to={q.x * TAU} color={i % 2 ? TEAL : '#4cc3b6'} o={1 - solid} />
          ))}
          {step === 4 && <>
            <Surf dep="solid" nu={60} nv={72} color={LIGHT} o={Math.min(1, solid)} fn={(u, v) => { const r = 2 * u, a = 1.5 * Math.PI * v; return [r * Math.cos(a), r * Math.sin(a), shellF(r) + Z0]; }} />
            <Surf dep="floor" nu={1} nv={72} color={LIGHT} o={solid} fn={(u, v) => { const r = 2 * u, a = 1.5 * Math.PI * v; return [r * Math.cos(a), r * Math.sin(a), Z0]; }} />
            {[0, 1.5 * Math.PI].map((a) => <group key={a}>
              <Surf dep={`cut${a}`} nu={60} nv={1} color={BLUE} o={solid} fn={(u, v) => [2 * u * Math.cos(a), 2 * u * Math.sin(a), shellF(2 * u) * v + Z0]} />
              <L pts={lin(0, 2, 60).map((x): P3 => [x * Math.cos(a), x * Math.sin(a), shellF(x) + Z0])} color={INK} w={2} o={solid} />
            </group>)}
            <L pts={lin(0, 1.5 * Math.PI, 90).map((a): P3 => [2 * Math.cos(a), 2 * Math.sin(a), Z0])} color={INK} w={1.2} o={solid} />
          </>}
        </Scene>
      </div>
      <div className="anab-3d-eq"><M>{eq}</M></div>
    </div>
  );
}
