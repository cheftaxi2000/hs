import { useState } from 'react';
import { M } from '../../components/Tex';
import { beyond, qAt, simple } from './beam';
import { num } from './kit';
import { Chips, Interactive, MdFig, Slider } from './MdFig';
import { M0, QLEN, RANGE, VL_H, VX0, VX1, loadsOf, verlaufScene, type LoadType } from './verlaufScene';

const TYPES: { key: LoadType; text: string }[] = [
  { key: 'F', text: 'Einzelkraft' },
  { key: 'q', text: 'Teil-Gleichlast' },
  { key: 'dreieck', text: 'Dreieckslast' },
  { key: 'M', text: 'Einzelmoment' },
];
const START: Record<LoadType, number> = { F: 0.6, q: 0.25, dreieck: 0, M: 0.4 };

/** Was am Cursor gilt: Form von Q und M im Abschnitt. */
function rule(type: LoadType, a: number, x: number) {
  if (type === 'dreieck') return <><M>q_y</M> linear, also <M>Q_y</M> eine Parabel und <M>M_z</M> kubisch.</>;
  if (type === 'q' && x > a && x < a + QLEN) return <><M>q_y</M> konstant, also <M>Q_y</M> linear und <M>M_z</M> eine Parabel.</>;
  return <>Hier ist <M p=",">q_y=0</M> also <M>Q_y</M> konstant und <M>M_z</M> linear.</>;
}

export function Verlaeufe() {
  const [type, setType] = useState<LoadType>('F');
  const [a, setA] = useState(START.F);
  const [x, setX] = useState(0.35);
  const all = simple(loadsOf(type, a)).all, v = beyond(all, x);
  const [lo, hi] = RANGE[type];
  const choose = (k: LoadType) => { setType(k); setA(START[k]); };
  const clampX = (u: number) => Math.round(Math.min(0.99, Math.max(0.01, u)) * 100) / 100;
  return (
    <Interactive
      controls={<>
        <Chips label="Last" options={TYPES} value={type} onChange={choose} />
        <Slider name={<>Stelle <M>x</M></>} min={0.01} max={0.99} step={0.01} value={x} onChange={setX} text={`${num(x)}\\,L`} />
        {type !== 'dreieck' && <Slider name="Lage der Last" min={lo} max={hi} step={0.01} value={a} onChange={setA} text={`${num(a)}\\,L`} />}
      </>}
      caption={<>
        <div><M>{`q_y(x)=${num(qAt(all, x))}\\,F/L`}</M></div>
        <div><M>{`Q_y(x)=${num(v.Q)}\\,F`}</M>, Steigung von <M>M_z</M> ist <M p=".">{`-Q_y=${num(-v.Q)}\\,F`}</M></div>
        <div><M>{`M_z(x)=${num(v.M, 3)}\\,FL`}</M></div>
        <div>{rule(type, a, x)}</div>
        <div>{type === 'M'
          ? <><M>M_z</M> ist minus die getönte Fläche unter <M p=",">Q_y</M> bei <M>{`M_0=${num(M0, 1)}\\,FL`}</M> springt es zusätzlich um <M p=".">-M_0</M></>
          : <><M>M_z</M> ist minus die getönte Fläche unter <M p=".">Q_y</M> Wo <M>Q_y</M> das Vorzeichen wechselt, ist <M>M_z</M> extremal.</>}</div>
      </>}
    >
      <MdFig scene={verlaufScene(type, a, x)} h={VL_H} label="Balken mit Last, Querkraftverlauf und Momentenverlauf mit Tangente"
        onPoint={(px) => setX(clampX((px - VX0) / (VX1 - VX0)))} />
    </Interactive>
  );
}
