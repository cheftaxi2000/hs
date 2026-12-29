/** Figuren zu Kapitel 9: Lagertypen, Lagerkräfte am Balken, Standfestigkeit. */
import { useRef, useState } from 'react';
import { M } from '../../components/Tex';
import { fmtNum } from '../../i18n';
import { SceneView } from '../../viz/force/K7Svg';
import { beamReactions, blocks, standing, unknowns, type Support, type Try } from './calc';
import { BG, BH, BL, BLB, BW, SPH, SPW, TH, TW, beamScene, bx, bxInv, standScene, supportScene } from './scenes9';
import { Chips, Slider, tex as t, useDrag, useWobble } from './ui';

const n = (x: number, d = 2) => fmtNum(x, d, 'de', true);

export function SupportsFig() {
  const [s, setS] = useState<Support>('los');
  const [m, setM] = useState<Try>('quer');
  const [view, setView] = useState<'try' | 'frei'>('try');
  const ref = useRef<HTMLElement>(null);
  const d = useWobble(ref, 2.8);
  const scene = supportScene(s, m, view === 'frei', d);
  const comps: Record<Support, string> = { los: 'A_y', pendel: 'A_y', fest: t`A_x,\ A_y`, ein: t`A_x,\ A_y,\ M_A` };
  return (
    <figure className="vdemo mc-fig" ref={ref}>
      <SceneView scene={scene} W={SPW} H={SPH} label="Träger an einem Lager; eine Bewegung wird versucht und vom Lager zugelassen oder verhindert" />
      <figcaption className="vdemo-readout mc-read">
        <Chips label="Lager" value={s} onPick={setS} items={[{ id: 'los', label: 'Loslager' }, { id: 'pendel', label: 'Pendelstütze' }, { id: 'fest', label: 'Festlager' }, { id: 'ein', label: 'Einspannung' }]} />
        <Chips label="Ansicht" value={view} onPick={setView} items={[{ id: 'try', label: 'bewegen' }, { id: 'frei', label: 'freischneiden' }]} />
        {view === 'try' && <Chips label="Versuch" value={m} onPick={setM} items={[{ id: 'quer', label: 'waagrecht schieben' }, { id: 'ab', label: 'hinunterdrücken' }, { id: 'auf', label: 'abheben' }, { id: 'dreh', label: 'drehen' }]} />}
        <div className="v-result mc-eq">{unknowns[s] === 1 ? 'Eine Unbekannte:' : `${unknowns[s]} Unbekannte:`} <M>{comps[s]}</M></div>
        {s === 'los' && <div className="vdemo-note">Das Loslager (Auflager) wirkt einseitig: Es kann nur drücken. Darum lässt sich der Träger abheben.</div>}
        {s === 'pendel' && <div className="vdemo-note">Die Stütze ist an beiden Enden gelenkig. Sie kann drücken und ziehen, aber nur längs ihrer Achse.</div>}
        {view === 'try' && blocks(s, m) && <div className="vdemo-note">Verhinderte Bewegung: Genau hier bringt das Lager eine Komponente auf.</div>}
      </figcaption>
    </figure>
  );
}

export function BeamFig() {
  const [a, setA] = useState(1.5);
  const [F, setF] = useState(2);
  const r = beamReactions(a, F, BG, BL, BLB);
  const scene = beamScene(a, F);
  const { svgRef, handlers } = useDrag(BW, BH, (p) => (p[1] < 120 && Math.abs(p[0] - bx(a)) < 60 ? 0 : null), (_, p) => setA(Math.round(Math.min(BLB, Math.max(0, bxInv(p[0]))) * 20) / 20));
  return (
    <figure className="vdemo mc-fig">
      <SceneView scene={scene} W={BW} H={BH} svgRef={svgRef} handlers={handlers} className="mc-drag" label="Balken auf zwei Auflagern mit verschiebbarer Last; darunter die Lagerkräfte als Funktion des Lastorts" />
      <figcaption className="vdemo-readout mc-read">
        <Slider label={<M>a</M>} min={0} max={6} step={0.05} value={a} onChange={setA} show={<M>{t`${n(a / BL)}\,L`}</M>} />
        <Slider label={<M>F</M>} min={0.5} max={3} step={0.25} value={F} onChange={setF} show={<M>{t`${n(F)}\,G`}</M>} />
        <div className="v-result mc-eq"><M>{t`\sum M_B:\ \ A_y=\tfrac{G}{4}+F\,\tfrac{L-a}{L}${r.lifts ? '<0' : `=${n(r.Ay)}\\,G`}`}</M></div>
        <div className="v-result mc-eq"><M>{t`\sum M_A:\ \ B_y=\tfrac{3G}{4}+F\,\tfrac{a}{L}${r.lifts ? '' : `=${n(r.By)}\\,G`}`}</M></div>
        {r.lifts
          ? <div className="vdemo-note">Ruhe wäre nur mit <M>{t`A_y<0`}</M> möglich. Ein Auflager kann nicht ziehen: Der Träger kippt um <M p=".">B</M></div>
          : <div className="vdemo-note"><M>{t`A_y+B_y=F+G`}</M>. Kippgrenze bei <M p=".">{r.aCrit <= BLB ? t`a=${n(r.aCrit / BL)}\,L` : t`a>\tfrac32 L`}</M></div>}
      </figcaption>
    </figure>
  );
}

export function StandFig() {
  const [K, setK] = useState(0.25);
  const [h, setH] = useState(1.4);
  const [b, setB] = useState(1.2);
  const [mu, setMu] = useState(0.6);
  const r = standing(K, h, b, mu);
  const scene = standScene(K, h, b, mu, 'de');
  return (
    <figure className="vdemo mc-fig">
      <SceneView scene={scene} W={TW} H={TH} label="Klotz auf rauem Boden mit waagrechter Kraft; der Angriffspunkt der Normalkraft wandert zur Kante" />
      <figcaption className="vdemo-readout mc-read">
        <Slider label={<M>K</M>} min={0} max={1} step={0.01} value={K} onChange={setK} show={<M>{t`${n(K)}\,G`}</M>} />
        <Slider label={<M>h</M>} min={0.2} max={2} step={0.05} value={h} onChange={setH} show={<M>{n(h)}</M>} />
        <Slider label={<M>b</M>} min={0.6} max={1.8} step={0.1} value={b} onChange={setB} show={<M>{n(b, 1)}</M>} />
        <Slider label={<M>\mu_0</M>} min={0.1} max={1} step={0.05} value={mu} onChange={setMu} show={<M>{n(mu)}</M>} />
        <table className="mc-table">
          <tbody>
            <tr><td>Kippgrenze</td><td><M>{t`K=\dfrac{G\,b}{2h}=${n(r.Kkipp)}\,G`}</M></td></tr>
            <tr><td>Gleitgrenze</td><td><M>{t`K=\mu_0\,G=${n(r.Kgleit)}\,G`}</M></td></tr>
          </tbody>
        </table>
        <div className="vdemo-note">Die kleinere Grenze entscheidet: Hier würde der Klotz bei wachsendem <M>K</M> zuerst {r.Kkipp <= r.Kgleit ? 'kippen' : 'gleiten'}.</div>
      </figcaption>
    </figure>
  );
}
