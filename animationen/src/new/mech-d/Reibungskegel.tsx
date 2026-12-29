import { useRef, useState } from 'react';
import { M } from '../../components/Tex';
import { useTicker } from '../../viz/force/lpDraw';
import { incline, mu1Of } from './friction';
import { D0, INCL_H, inclineScene } from './inclineScene';
import { num } from './kit';
import { Interactive, MdFig, Slider } from './MdFig';

export function Reibungskegel() {
  const [alpha, setAlpha] = useState(20);
  const [mu0, setMu0] = useState(0.5);
  const r = incline(alpha, mu0);
  const ref = useRef<HTMLDivElement>(null);
  const time = useTicker(ref, r.slides);
  // gleitender Klotz: gleichmässig beschleunigt, beginnt immer wieder oben
  const T = 2.4;
  const d = r.slides ? D0 + 35 - 0.5 * Math.min(600 * r.acc, 80) * (time % T) ** 2 * 0.6 : D0;
  return (
    <div ref={ref}>
      <Interactive
        controls={<>
          <Slider name={<>Neigung <M>{'\\alpha'}</M></>} min={0} max={45} step={1} value={alpha} onChange={setAlpha} text={`${alpha}^\\circ`} />
          <Slider name={<>Haftreibung <M>{'\\mu_0'}</M></>} min={0.1} max={1} step={0.05} value={mu0} onChange={setMu0} text={num(mu0)} />
        </>}
        caption={<>
          <div><span className={`md-state ${r.slides ? 'bad' : 'ok'}`}>{r.slides ? 'Gleiten' : 'Haften'}</span></div>
          <div className="row"><M>{`\\tan\\alpha=${num(Math.tan((alpha * Math.PI) / 180))}\\ ${r.slides ? '>' : '\\le'}\\ \\mu_0=${num(mu0)}`}</M></div>
          <div className="row"><M>{`\\rho_0=\\arctan\\mu_0=${num(r.rho0, 1)}^\\circ`}</M></div>
          {r.slides
            ? <div><M>{'\\v R'}</M> liegt nicht mehr senkrecht über <M p=".">{'\\v G'}</M> Es wirkt die Gleitreibung <M>{`F_R=\\mu_1 N`}</M>, und der Klotz beschleunigt. Annahme für die Figur: <M p=".">{`\\mu_1=0{,}8\\,\\mu_0=${num(mu1Of(mu0))}`}</M></div>
            : <div><M>{'\\v R=\\v N+\\v F_R'}</M> steht genau senkrecht nach oben und hebt <M>{'\\v G'}</M> auf. Die Haftreibung ist nur so gross wie nötig: <M p=".">{`F_R=G\\sin\\alpha`}</M></div>}
        </>}
      >
        <MdFig scene={inclineScene(alpha, mu0, d)} h={INCL_H} label="Klotz auf der schiefen Ebene mit Reibungskegel" />
      </Interactive>
    </div>
  );
}
