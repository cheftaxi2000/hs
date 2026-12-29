import { useState } from 'react';
import { M } from '../../components/Tex';
import { CHAIN_H, chainScene } from './chainScene';
import { num } from './kit';
import { Interactive, MdFig, Slider } from './MdFig';
import { catenary } from './rope';

export function Kettenlinie() {
  const [a, setA] = useState(0.35);
  const [u, setU] = useState(0.7);
  const c = catenary(a);
  const err = (1 - c.sagParabola / c.sag) * 100;
  return (
    <Interactive
      controls={<>
        <Slider name={<>Horizontalzug <M>H/(pl)</M></>} min={0.25} max={0.8} step={0.01} value={a} onChange={setA} text={num(a)} />
        <Slider name={<>Punkt <M>P</M></>} min={-1} max={1} step={0.02} value={u} onChange={setU} text={`x=${num(u / 2)}\\,l`} />
      </>}
      caption={<>
        <div><M>{`f=a\\Bigl(\\cosh\\tfrac{l}{2a}-1\\Bigr)=${num(c.sag, 3)}\\,l`}</M></div>
        <div>Parabel (gestrichelt): <M>{`f\\approx\\tfrac{l^2}{8a}=${num(c.sagParabola, 3)}\\,l`}</M>, um <M>{`${num(err, 1)}\\,\\%`}</M> zu klein.</div>
        <div>Nötige Seillänge <M p=".">{`L=2a\\sinh\\tfrac{l}{2a}=${num(c.length, 3)}\\,l`}</M></div>
        <div>In <M p=":">P</M> <M>{`H=${num(c.H)}\\,pl`}</M>, <M>{`V=ps=${num(Math.abs(c.V(u / 2)))}\\,pl`}</M>, <M p=".">{`S=py=${num(c.S(u / 2))}\\,pl`}</M></div>
      </>}
    >
      <MdFig scene={chainScene(a, u)} h={CHAIN_H} label="Kettenlinie mit den Kräften am Seilstück vom Scheitel bis P" />
    </Interactive>
  );
}
