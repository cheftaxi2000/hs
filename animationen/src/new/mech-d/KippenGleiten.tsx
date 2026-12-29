import { useState } from 'react';
import { M } from '../../components/Tex';
import { CAB_H, cabinetScene } from './cabinetScene';
import { cabinet, mu1Of } from './friction';
import { num } from './kit';
import { Interactive, MdFig, Slider } from './MdFig';

export function KippenGleiten() {
  const [F, setF] = useState(0.3);
  const [y, setY] = useState(1.4);
  const [mu0, setMu0] = useState(0.5);
  const c = cabinet(F, y, mu0);
  const text = c.state === 'ruhe' ? 'Ruhe' : c.state === 'kippen' ? 'Kippt' : 'Gleitet';
  return (
    <Interactive
      controls={<>
        <Slider name={<>Kraft <M>F/G</M></>} min={0} max={1.1} step={0.01} value={F} onChange={setF} text={num(F)} />
        <Slider name={<>Höhe <M>y/b</M></>} min={0.2} max={1.9} step={0.05} value={y} onChange={setY} text={num(y)} />
        <Slider name={<>Haftreibung <M>{'\\mu_0'}</M></>} min={0.2} max={0.8} step={0.05} value={mu0} onChange={setMu0} text={num(mu0)} />
      </>}
      caption={<>
        <div><span className={`md-state ${c.state === 'ruhe' ? 'ok' : 'bad'}`}>{text}</span></div>
        <div>Gleiten ab <M>{`F/G=\\mu_0=${num(c.slideAt)}`}</M>, Kippen ab <M p=".">{`F/G=b/(2y)=${num(c.tipAt)}`}</M></div>
        <div>Bei dieser Höhe kommt beim Steigern der Kraft zuerst das {c.first === 'kippen' ? 'Kippen' : 'Gleiten'}.</div>
        <div>{c.state === 'ruhe'
          ? <>In Ruhe wandert <M>{'\\v N'}</M> um <M>{`e=F\\,y/G=${num(c.e)}\\,b`}</M> aus der Mitte.</>
          : c.state === 'kippen'
            ? <><M>{'\\v N'}</M> müsste ausserhalb der Standfläche angreifen (<M>{`e>b/2`}</M>). Das geht nicht: Der Schrank kippt um die Kante.</>
            : <><M>{'F_R=F'}</M> müsste grösser als <M>{'\\mu_0 N'}</M> sein. Das geht nicht: Der Schrank rutscht. Gezeichnet ist dann die Gleitreibung <M>{'F_R=\\mu_1 N'}</M> (Annahme: <M>{`\\mu_1=0{,}8\\,\\mu_0=${num(mu1Of(mu0))}`}</M>).</>}</div>
      </>}
    >
      <MdFig scene={cabinetScene(F, y, mu0)} h={CAB_H} label="Schrank mit Schubkraft und Grenzdiagramm für Kippen und Gleiten" />
    </Interactive>
  );
}
