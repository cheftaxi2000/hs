import { useState } from 'react';
import { M } from '../../components/Tex';
import { ladder } from './friction';
import { num } from './kit';
import { LAD_H, ladderScene } from './ladderScene';
import { Interactive, MdFig, Slider } from './MdFig';

export function Leiter() {
  const [alpha, setAlpha] = useState(62);
  const [s, setS] = useState(0.6);
  const [P, setP] = useState(2);
  const [mu0, setMu0] = useState(0.4);
  const r = ladder(alpha, s, P, mu0);
  return (
    <Interactive
      controls={<>
        <Slider name="Person steigt" min={0} max={1} step={0.02} value={s} onChange={setS} text={`${num(s)}\\,L`} />
        <Slider name={<>Winkel <M>{'\\alpha'}</M></>} min={40} max={80} step={1} value={alpha} onChange={setAlpha} text={`${alpha}^\\circ`} />
        <Slider name={<>Person <M>P/G</M></>} min={0} max={3} step={0.25} value={P} onChange={setP} text={num(P)} />
        <Slider name={<>Haftreibung <M>{'\\mu_0'}</M></>} min={0.2} max={0.8} step={0.05} value={mu0} onChange={setMu0} text={num(mu0)} />
      </>}
      caption={<>
        <div><span className={`md-state ${r.slips ? 'bad' : 'ok'}`}>{r.slips ? 'Leiter rutscht' : 'Leiter steht'}</span></div>
        <div><M>{`N_A=G+P=${num(r.NA)}\\,G`}</M></div>
        <div><M>{`F_R=N_B=\\dfrac{G/2+P\\,s/L}{\\tan\\alpha}=${num(r.NB)}\\,G`}</M></div>
        <div><M>{`\\dfrac{F_R}{N_A}=${num(r.ratio)}\\ ${r.slips ? '>' : '\\le'}\\ \\mu_0=${num(mu0)}`}</M></div>
        <div>{r.slips
          ? <>Die nötige Bodenkraft läge ausserhalb des Reibungskegels. So viel Haftreibung gibt der Boden nicht her.</>
          : <><M p=",">{'\\v R_A'}</M> <M>{'\\v N_B'}</M> und die Gesamtlast schneiden sich in <M p=".">K</M></>}</div>
      </>}
    >
      <MdFig scene={ladderScene(alpha, s, P, mu0)} h={LAD_H} label="Leiter an der Wand mit Bodenkraft im Reibungskegel" />
    </Interactive>
  );
}
