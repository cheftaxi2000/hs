import { useState } from 'react';
import { M } from '../../components/Tex';
import { beyond } from './beam';
import { Chips, Interactive, MdFig, Slider } from './MdFig';
import { A_LOAD, LOADS, SCH_H, X0, X1, schnittScene, valueTex, type CaseId, type Side } from './schnittScene';
import { num } from './kit';

const t = String.raw;
const CASES: { key: CaseId; text: string }[] = [
  { key: 'schraeg', text: 'Schräge Einzellast' },
  { key: 'gleich', text: 'Gleichlast' },
  { key: 'krag', text: 'Kragarm' },
];
const SIDES: { key: Side; text: string }[] = [{ key: 'links', text: 'Linker Teil' }, { key: 'rechts', text: 'Rechter Teil' }];

/** Gleichgewicht am betrachteten Teil, nach den Schnittgrössen aufgelöst. */
function equations(id: CaseId, side: Side, x: number): { N: string; Q: string; M: string } {
  const before = x < A_LOAD;
  if (id === 'schraeg') {
    if (side === 'links') return before
      ? { N: t`-A_x`, Q: t`-A_y`, M: t`A_y\,x` }
      : { N: t`-A_x-F\cos 60^\circ`, Q: t`-A_y+F\sin 60^\circ`, M: t`A_y\,x-F\sin 60^\circ\,(x-a)` };
    return before
      ? { N: t`F\cos 60^\circ`, Q: t`B_y-F\sin 60^\circ`, M: t`B_y(L-x)-F\sin 60^\circ\,(a-x)` }
      : { N: '0', Q: 'B_y', M: t`B_y\,(L-x)` };
  }
  if (id === 'gleich') return side === 'links'
    ? { N: '0', Q: t`-A_y+q\,x`, M: t`A_y\,x-\tfrac12 q\,x^2` }
    : { N: '0', Q: t`B_y-q\,(L-x)`, M: t`B_y(L-x)-\tfrac12 q\,(L-x)^2` };
  return side === 'links'
    ? { N: 'S', Q: 'F', M: t`-F\,x` }
    : { N: 'E_x', Q: 'E_y', M: t`E_y\,(L-x)-M_E` };
}

const DATA: Record<CaseId, string> = {
  schraeg: t`A_y=0{,}35\,F,\ B_y=0{,}52\,F,\ A_x=-0{,}5\,F`,
  gleich: t`A_y=B_y=\tfrac12 qL`,
  krag: t`S=\tfrac12 F,\ E_x=\tfrac12 F,\ E_y=F,\ M_E=FL`,
};

export function Schnittmethode() {
  const [id, setId] = useState<CaseId>('schraeg');
  const [side, setSide] = useState<Side>('links');
  const [x, setX] = useState(0.4);
  const v = beyond(LOADS[id], x), eq = equations(id, side, x);
  const clampX = (u: number) => Math.round(Math.min(0.95, Math.max(0.05, u)) * 100) / 100;
  return (
    <Interactive
      controls={<>
        <Chips label="Belastung" options={CASES} value={id} onChange={setId} />
        <Chips label="Betrachteter Teil" options={SIDES} value={side} onChange={setSide} />
        <Slider name={<>Schnitt bei <M>x</M></>} min={0.05} max={0.95} step={0.01} value={x} onChange={setX} text={`${num(x)}\\,L`} />
      </>}
      caption={<>
        {id === 'schraeg' && <div><M>F</M> greift unter <M>{t`60^\circ`}</M> zur Achse bei <M p=".">{t`x=a=0{,}6\,L`}</M></div>}
        <div><M>{DATA[id]}</M></div>
        <div><M>{eq.N === '0' ? 'N=0' : `N=${eq.N}=${valueTex(id, 'N', v.N)}`}</M></div>
        <div><M>{`Q_y=${eq.Q}=${valueTex(id, 'Q', v.Q)}`}</M></div>
        <div><M>{`M_z=${eq.M}=${valueTex(id, 'M', v.M)}`}</M></div>
        <div>{side === 'links'
          ? <>Positives Schnittufer: <M>N</M>, <M>Q_y</M>, <M>M_z</M> sind in die positiven Richtungen angetragen.</>
          : <>Negatives Schnittufer: Alle drei sind entgegengesetzt angetragen, die Werte bleiben dieselben.</>}</div>
      </>}
    >
      <MdFig scene={schnittScene(id, side, x)} h={SCH_H} label="Freigeschnittener Balkenteil mit Schnittgrössen und den Diagrammen für N, Q und M"
        onPoint={(px) => setX(clampX((px - X0) / (X1 - X0)))} />
    </Interactive>
  );
}
