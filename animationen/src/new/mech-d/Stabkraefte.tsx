import { useState } from 'react';
import { M } from '../../components/Tex';
import { Chips, Interactive, MdFig, Slider } from './MdFig';
import { LOAD_NODES, STAB_H, stabScene, stabSolution } from './stabScene';
import { BRIDGE, type NullRule } from './truss';

const name = (i: number) => BRIDGE.bars[i].join('');
const why: Record<NullRule['rule'], string> = {
  zwei: 'unbelastet, zwei Stäbe nicht in einer Linie',
  drei: 'unbelastet, die zwei anderen Stäbe liegen in einer Linie',
  last: 'die Last wirkt längs des anderen Stabs',
  eins: 'unbelastet, nur noch ein Stab übrig',
};

export function Stabkraefte() {
  const [node, setNode] = useState<string>('D');
  const [deg, setDeg] = useState(0);
  const { S, rules } = stabSolution(node, deg);
  const zeros = S.map((v, i) => (Math.abs(v) < 1e-9 ? i : -1)).filter((i) => i >= 0);
  const rest = zeros.filter((i) => !rules.some((r) => r.bar === i));
  const byNode = [...new Set(rules.map((r) => r.node))].map((n) => ({ n, list: rules.filter((r) => r.node === n) }));
  return (
    <Interactive
      controls={<>
        <Chips label="Lastknoten" value={node} onChange={setNode} options={LOAD_NODES.map((n) => ({ key: n, text: <>Last in <M>{n}</M></> }))} />
        <Slider name="Neigung der Last" min={-45} max={45} step={5} value={deg} onChange={setDeg} text={`${deg}^\\circ`} />
      </>}
      caption={<>
        <div className="row"><span className="ink-point">rot: Zug, <M>{'S>0'}</M></span><span className="ink-x">blau: Druck, <M>{'S<0'}</M></span><span className="ink-muted">gestrichelt: Nullstab</span><span>Zahlen in Vielfachen von <M>F</M></span></div>
        <div className="md-nulls">
          {zeros.length === 0 ? <div>Bei dieser Last trägt jeder Stab eine Kraft.</div> : byNode.map(({ n, list }) => (
            <div key={n}>Nullstab {list.map((r, k) => <span key={r.bar}>{k > 0 && ' und '}<M>{name(r.bar)}</M></span>)}: Knoten <M>{n}</M>, {why[list[0].rule]}.</div>
          ))}
          {rest.length > 0 && <div>Die Last wirkt genau längs des Endstabs ins Lager: Alle übrigen Stäbe sind spannungsfrei.</div>}
        </div>
      </>}
    >
      <MdFig scene={stabScene(node, deg)} h={STAB_H} label="Brückenträger mit farbig markierten Stabkräften" />
    </Interactive>
  );
}
