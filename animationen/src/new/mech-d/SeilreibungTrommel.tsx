import { useState } from 'react';
import { M } from '../../components/Tex';
import { DRUM_H, big, drumScene } from './drumScene';
import { num } from './kit';
import { Interactive, MdFig, Slider } from './MdFig';
import { capstan } from './rope';

export function SeilreibungTrommel() {
  const [turns, setTurns] = useState(1.5);
  const [mu, setMu] = useState(0.3);
  const factor = capstan(mu, turns * 2 * Math.PI);
  const S2 = 100 * factor;
  return (
    <Interactive
      controls={<>
        <Slider name="Umschlingungen" min={0.25} max={3} step={0.25} value={turns} onChange={setTurns} text={num(turns)} />
        <Slider name={<>Haftreibung <M>{'\\mu_0'}</M></>} min={0.1} max={0.6} step={0.05} value={mu} onChange={setMu} text={num(mu)} />
      </>}
      caption={<>
        <div><M>{`\\alpha=${num(turns)}\\cdot 2\\pi=${num(turns * 2 * Math.PI)}`}</M></div>
        <div><M>{`e^{\\mu_0\\alpha}=${big(factor)}`}</M></div>
        <div>Wer mit <M>{'S_1=100\\,\\mathrm N'}</M> hält, hält bis <M>{`S_2=${big(S2)}\\,\\mathrm N`}</M>, das Gewicht von etwa <M p=".">{`${big(S2 / 9.81)}\\,\\mathrm{kg}`}</M></div>
        <div>Jede weitere ganze Umschlingung vervielfacht <M>{'S_2'}</M> mit <M p=".">{`e^{2\\pi\\mu_0}=${big(capstan(mu, 2 * Math.PI))}`}</M></div>
      </>}
    >
      <MdFig scene={drumScene(turns, mu)} h={DRUM_H} label="Seil um eine Trommel und Verlauf der Seilkraft über dem Umschlingungswinkel" />
    </Interactive>
  );
}
