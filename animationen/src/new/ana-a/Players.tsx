/** Schrittfiguren der Gruppe ana-a: Bildunterschriften zu den Szenen aus viz/ana. */
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { M } from '../../components/Tex';
import { T, useTr } from '../../i18n';
import { SceneFig } from '../../viz/ana/Week1Figures';
import { halfScene, harmScene, mbScene } from '../../viz/ana/week1Scenes';
import { SinCircle } from '../../viz/ana/W2Figures';
import { sinFrame } from '../../viz/ana/w2Geom';
import { BisectPlot, MirrorPlayer } from '../../viz/ana/W3Figures';
import { MIRROR, texNum, type MirrorId } from '../../viz/ana/w3scenes';
import { SecantFig } from '../../viz/ana/W4Figures';
import { MvtFigure } from '../../viz/ana/Week5Figures';
import { MulAnimFig } from '../../viz/ana/W6Figures';
import { CoshAnimFig } from '../../viz/ana/W7Figures';
import './ana-a.css';
const t = String.raw;
export function MbPlayer() {
  const tr = useTr();
  return (
    <StepPlayer
            label={tr('Animation: die kleinste obere Schranke S ist der Grenzwert einer wachsenden Folge', 'Animation: the least upper bound S is the limit of an increasing sequence')}
            steps={[
              { ms: 2500, holdMs: 2500, caption: <T
                de={<>Die Folge <M>{t`a_n = 1 - \frac1n`}</M> wächst monoton. Sie ist beschränkt: Alle Glieder liegen unter <M>{t`1{,}6`}</M> (magenta).</>}
                en={<>The sequence <M>{t`a_n = 1 - \frac1n`}</M> is increasing. It is bounded: every term lies below <M>{t`1.6`}</M> (magenta).</>} /> },
              { ms: 2200, holdMs: 3000, caption: <T
                de={<>Schiebe die Schranke so tief wie möglich: bis <M p=".">{t`S = 1`}</M> Jede tiefere Linie würde früher oder später von einem Glied durchstossen.</>}
                en={<>Push the bound down as far as possible: to <M p=".">{t`S = 1`}</M> Any lower line would sooner or later be pierced by a term.</>} /> },
              { ms: 1800, holdMs: 3000, caption: <T
                de={<>Ein Streifen der Breite <M>{t`\varepsilon = 0{,}15`}</M> unter <M p=".">S</M> <M>{t`S - \varepsilon`}</M> ist keine Schranke mehr, also liegt ein Glied darüber: <M p=".">{t`a_N = a_7`}</M></>}
                en={<>A strip of width <M>{t`\varepsilon = 0.15`}</M> below <M p=".">S</M> <M>{t`S - \varepsilon`}</M> is no bound any more, so some term lies above it: <M p=".">{t`a_N = a_7`}</M></>} /> },
              { ms: 1800, caption: <T
                de={<>Die Folge wächst: Alle späteren Glieder liegen über <M>{t`a_N`}</M> und unter <M>S</M> – im Streifen. Das klappt für jedes <M p=":">\varepsilon</M> <M p=".">{t`a_n \to S`}</M></>}
                en={<>The sequence increases: every later term lies above <M>{t`a_N`}</M> and below <M>S</M> – in the strip. This works for every <M p=":">\varepsilon</M> <M p=".">{t`a_n \to S`}</M></>} /> },
            ]}
          >
            {(step, tt) => <SceneFig build={mbScene} step={step} t={tt} label={tr('wachsende Folge unter einer Schranke', 'increasing sequence below a bound')} />}
          </StepPlayer>
  );
}
export function HalfPlayer() {
  const tr = useTr();
  return (
    <StepPlayer
            label={tr('Animation: ein Balken der Länge 6 wird mit 3, 3/2, 3/4, … gefüllt', 'Animation: a bar of length 6 is filled with 3, 3/2, 3/4, …')}
            steps={[
              { ms: 1400, holdMs: 2200, caption: <T de={<>Das erste Glied <M p=".">3</M> Bis <M>6</M> fehlen noch <M p=".">3</M></>} en={<>The first term <M p=".">3</M> Up to <M p=",">6</M> <M>3</M> is still missing.</>} /> },
              { ms: 1400, holdMs: 2200, caption: <T de={<>Dazu <M p=":">{t`\frac32`}</M> die Hälfte der Lücke. Es fehlen noch <M p=".">{t`1{,}5`}</M></>} en={<>Add <M p=":">{t`\frac32`}</M> half of the gap. Still missing: <M p=".">{t`1.5`}</M></>} /> },
              { ms: 1400, holdMs: 2200, caption: <T de={<>Dazu <M p=":">{t`\frac34`}</M> wieder die halbe Lücke. Es fehlen <M p=".">{t`0{,}75`}</M></>} en={<>Add <M p=":">{t`\frac34`}</M> again half of the gap. Missing: <M p=".">{t`0.75`}</M></>} /> },
              { ms: 1400, holdMs: 2200, caption: <T de={<>Dazu <M p=".">{t`\frac38`}</M> Jedes Glied füllt genau die halbe Lücke – nie mehr.</>} en={<>Add <M p=".">{t`\frac38`}</M> Every term fills exactly half of the gap – never more.</>} /> },
              { ms: 2500, caption: <T
                de={<>Die Lücke halbiert sich bei jedem Glied und geht gegen <M p=".">0</M> Die Teilsummen kommen <M>6</M> beliebig nahe, ohne darüber zu gehen: <M p=".">{t`S_\infty = 6`}</M></>}
                en={<>The gap halves with every term and tends to <M p=".">0</M> The partial sums come arbitrarily close to <M p=",">6</M> never passing it: <M p=".">{t`S_\infty = 6`}</M></>} /> },
            ]}
          >
            {(step, tt) => <SceneFig build={halfScene} step={step} t={tt} label={tr('Balken', 'bar')} />}
          </StepPlayer>
  );
}
export function HarmPlayer() {
  const tr = useTr();
  return (
    <StepPlayer
            label={tr('Animation: die Glieder 1/k als Säulen, in Gruppen auf das kleinste Glied verkleinert', 'Animation: the terms 1/k as columns, cut down group by group to the smallest term')}
            steps={[
              { ms: 1500, holdMs: 3000, caption: <T
                de={<>Die Glieder <M>{t`\frac1k`}</M> als Säulen der Breite <M p=":">1</M> die Fläche ist das Glied. Sie werden immer kleiner. Blau: die ersten beiden, <M p=".">{t`1 + \frac12`}</M></>}
                en={<>The terms <M>{t`\frac1k`}</M> as columns of width <M p=":">1</M> the area is the term. They get ever smaller. Blue: the first two, <M p=".">{t`1 + \frac12`}</M></>} /> },
              { ms: 1600, holdMs: 3000, caption: <T
                de={<>Magenta: <M p=".">{t`\frac13 + \frac14`}</M> Ersetzt man <M>{t`\frac13`}</M> durch das kleinere <M p=",">{t`\frac14`}</M> wird die Summe kleiner: <M p=".">{t`\frac13 + \frac14 > \frac14 + \frac14 = \frac12`}</M></>}
                en={<>Magenta: <M p=".">{t`\frac13 + \frac14`}</M> Cutting <M>{t`\frac13`}</M> down to <M>{t`\frac14`}</M> makes it smaller: <M p=".">{t`\frac13 + \frac14 > \frac14 + \frac14 = \frac12`}</M></>} /> },
              { ms: 1600, holdMs: 3000, caption: <T
                de={<>Grün: <M>{t`\frac15`}</M> bis <M p=",">{t`\frac18`}</M> vier Glieder, jedes mindestens <M p=".">{t`\frac18`}</M> Zusammen mehr als <M p=".">{t`4\cdot\frac18 = \frac12`}</M></>}
                en={<>Green: <M>{t`\frac15`}</M> to <M p=",">{t`\frac18`}</M> four terms, each at least <M p=".">{t`\frac18`}</M> Together more than <M p=".">{t`4\cdot\frac18 = \frac12`}</M></>} /> },
              { ms: 1600, holdMs: 3000, caption: <T
                de={<>Violett: <M>{t`\frac19`}</M> bis <M p=",">{t`\frac1{16}`}</M> acht Glieder, zusammen mehr als <M p=".">{t`8\cdot\frac1{16} = \frac12`}</M> Jede Gruppe ist doppelt so lang wie die vorige.</>}
                en={<>Purple: <M>{t`\frac19`}</M> to <M p=",">{t`\frac1{16}`}</M> eight terms, together more than <M p=".">{t`8\cdot\frac1{16} = \frac12`}</M> Each group is twice as long as the one before.</>} /> },
              { ms: 1500, caption: <T
                de={<>Jede Gruppe bringt mindestens <M p=",">{t`\frac12`}</M> und es gibt unendlich viele Gruppen. Also <M p=":">{t`S_{2^m} \ge 1 + \frac m2 \to \infty`}</M> Die Reihe divergiert.</>}
                en={<>Every group adds at least <M p=",">{t`\frac12`}</M> and there are infinitely many groups. So <M p=":">{t`S_{2^m} \ge 1 + \frac m2 \to \infty`}</M> the series diverges.</>} /> },
            ]}
          >
            {(step, tt) => <SceneFig build={harmScene} step={step} t={tt} label={tr('Säulen 1/k', 'columns 1/k')} />}
          </StepPlayer>
  );
}
export function SinPlayer() {
  const tr = useTr();
  return (
    <StepPlayer
            label={tr('Animation: Einheitskreis, drei Flächen, Einschnürung von x durch sin x', 'Animation: unit circle, three areas, squeezing x over sin x')}
            steps={[
              { ms: 1800, holdMs: 2500, caption: <T
                de={<>Einheitskreis (Radius <M p="),">1</M> Winkel <M>x</M> im Bogenmass. <M>x</M> ist die Länge des violetten Bogens von <M>A</M> nach <M p=".">P</M></>}
                en={<>Unit circle (radius <M p="),">1</M> angle <M>x</M> in radians. <M>x</M> is the length of the purple arc from <M>A</M> to <M p=".">P</M></>} /> },
              { ms: 600, holdMs: 3000, caption: <T
                de={<>Blau das Dreieck <M p=":">{t`OAP`}</M> Grundlinie <M p=",">1</M> Höhe <M p=".">{t`\sin x`}</M> Fläche <M p=".">{t`\tfrac12\sin x`}</M></>}
                en={<>Blue: the triangle <M p=";">{t`OAP`}</M> base <M p=",">1</M> height <M p=".">{t`\sin x`}</M> Area <M p=".">{t`\tfrac12\sin x`}</M></>} /> },
              { ms: 600, holdMs: 3500, caption: <T
                de={<>Türkis der Kreissektor; er enthält das Dreieck. Ein ganzer Kreis (Winkel <M p=")">{t`2\pi`}</M> hat Fläche <M p=",">\pi</M> der Sektor also <M p=".">{t`\tfrac12 x`}</M></>}
                en={<>Teal: the circular sector; it contains the triangle. A whole circle (angle <M p=")">{t`2\pi`}</M> has area <M p=",">\pi</M> so the sector has <M p=".">{t`\tfrac12 x`}</M></>} /> },
              { ms: 600, holdMs: 3500, caption: <T
                de={<>Magenta das Dreieck <M>{t`OAT`}</M> mit Höhe <M p=";">{t`\tan x`}</M> es enthält den Sektor. Also <M p=".">{t`\tfrac12\sin x \le \tfrac12 x \le \tfrac12\tan x`}</M></>}
                en={<>Magenta: the triangle <M>{t`OAT`}</M> with height <M p=";">{t`\tan x`}</M> it contains the sector. So <M p=".">{t`\tfrac12\sin x \le \tfrac12 x \le \tfrac12\tan x`}</M></>} /> },
              { ms: 3500, holdMs: 3000, caption: <T
                de={<>Durch <M>{t`\tfrac12\sin x`}</M> teilen: <M p=".">{t`1 \le \frac{x}{\sin x} \le \frac{1}{\cos x}`}</M> Für <M>{t`x\to0`}</M> geht <M p=".">{t`\cos x \to 1`}</M> Also ist <M>{t`\frac{x}{\sin x}`}</M> eingeklemmt und geht gegen <M p=".">1</M> Damit geht auch der Kehrwert <M>{t`\frac{\sin x}{x}`}</M> gegen <M p=".">1</M></>}
                en={<>Divide by <M p=":">{t`\tfrac12\sin x`}</M> <M p=".">{t`1 \le \frac{x}{\sin x} \le \frac{1}{\cos x}`}</M> As <M p=",">{t`x\to0`}</M> <M p=".">{t`\cos x \to 1`}</M> So <M>{t`\frac{x}{\sin x}`}</M> is squeezed and tends to <M p=".">1</M> Hence its reciprocal <M>{t`\frac{\sin x}{x}`}</M> tends to <M p=".">1</M> too.</>} /> },
            ]}
          >
            {(step, tt) => <SinCircle fr={sinFrame(step, tt)} />}
          </StepPlayer>
  );
}
export function BisectPlayer() {
  const tr = useTr();
  return (
    <StepPlayer
            label={tr('Animation: Bisektion für x hoch 3 minus x minus 1', 'Animation: bisection for x cubed minus x minus 1')}
            steps={[
              { ms: 1500, holdMs: 2500, caption: <T de={<>Start: <M p=".">{t`f(1) < 0 < f(2)`}</M> Nach dem Zwischenwertsatz liegt in <M>{t`[1;\ 2]`}</M> eine Nullstelle.</>} en={<>Start: <M p=".">{t`f(1) < 0 < f(2)`}</M> By the IVT a zero lies in <M p=".">{t`[1, 2]`}</M></>} /> },
              { ms: 3000, holdMs: 2500, caption: <T de={<>Mitte <M p=":">{t`1{,}5`}</M> <M p=".">{t`f(1{,}5) = 0{,}875 > 0`}</M> Der Vorzeichenwechsel liegt links: weiter mit <M p=".">{t`[1;\ 1{,}5]`}</M></>} en={<>Midpoint <M p=":">{t`1.5`}</M> <M p=".">{t`f(1.5) = 0.875 > 0`}</M> The change of sign is on the left: continue with <M p=".">{t`[1, 1.5]`}</M></>} /> },
              { ms: 3000, holdMs: 2500, caption: <T de={<>Mitte <M p=":">{t`1{,}25`}</M> <M p=".">{t`f \approx -0{,}297 < 0`}</M> Wechsel rechts: <M p=".">{t`[1{,}25;\ 1{,}5]`}</M></>} en={<>Midpoint <M p=":">{t`1.25`}</M> <M p=".">{t`f \approx -0.297 < 0`}</M> Change on the right: <M p=".">{t`[1.25, 1.5]`}</M></>} /> },
              { ms: 3000, holdMs: 2500, caption: <T de={<>Mitte <M p=":">{t`1{,}375`}</M> <M p=".">{t`f \approx 0{,}225 > 0`}</M> Weiter mit <M p=".">{t`[1{,}25;\ 1{,}375]`}</M></>} en={<>Midpoint <M p=":">{t`1.375`}</M> <M p=".">{t`f \approx 0.225 > 0`}</M> Continue with <M p=".">{t`[1.25, 1.375]`}</M></>} /> },
              { ms: 3000, holdMs: 2500, caption: <T de={<>Mitte <M p=":">{t`1{,}3125`}</M> <M p=".">{t`f \approx -0{,}052 < 0`}</M> Weiter mit <M p=".">{t`[1{,}3125;\ 1{,}375]`}</M></>} en={<>Midpoint <M p=":">{t`1.3125`}</M> <M p=".">{t`f \approx -0.052 < 0`}</M> Continue with <M p=".">{t`[1.3125, 1.375]`}</M></>} /> },
              { ms: 2500, caption: <T de={<>Jeder Schritt halbiert das Intervall. Nach 20 Schritten ist es kürzer als <M p=":">{t`0{,}000001`}</M> <M p=".">{t`c \approx 1{,}3247`}</M></>} en={<>Every step halves the interval. After 20 steps it is shorter than <M p=":">{t`0.000001`}</M> <M p=".">{t`c \approx 1.3247`}</M></>} /> },
            ]}
          >
            {(s, tt) => <div className="ana-a-pad"><BisectPlot step={s} t={tt} /></div>}
          </StepPlayer>
  );
}
export function SecantPlayer() {
  const tr = useTr();
  return (
    <StepPlayer
          label={tr('Animation: Q rutscht auf der Parabel zu P, die Sekante wird zur Tangente', 'Animation: Q slides along the parabola towards P, the secant becomes the tangent')}
          steps={[
            { ms: 2200, holdMs: 3000, caption: <T
              de={<>Die Sekante (türkis) geht durch <M>{t`P(1, 1)`}</M> und <M p=".">{t`Q(2, 4)`}</M> Steigungsdreieck: <M>{t`\Delta x = 1`}</M> nach rechts, <M>{t`\Delta y = 3`}</M> nach oben. Also <M p=".">{t`m = 3`}</M></>}
              en={<>The secant (teal) passes through <M>{t`P(1, 1)`}</M> and <M p=".">{t`Q(2, 4)`}</M> Slope triangle: <M>{t`\Delta x = 1`}</M> to the right, <M>{t`\Delta y = 3`}</M> up. So <M p=".">{t`m = 3`}</M></>} /> },
            { ms: 2500, holdMs: 2500, caption: <T
              de={<><M>Q</M> rutscht zurück bis <M p=".">{t`h = 0{,}5`}</M> Die Sekante wird flacher: <M p=".">{t`m = 2{,}5`}</M></>}
              en={<><M>Q</M> slides back to <M p=".">{t`h = 0.5`}</M> The secant gets flatter: <M p=".">{t`m = 2.5`}</M></>} /> },
            { ms: 2500, holdMs: 2500, caption: <T
              de={<><M p=":">{t`h = 0{,}1`}</M> <M>Q</M> ist schon nahe bei <M p=".">P</M> Das Dreieck ist winzig, sein Verhältnis nicht: <M p=".">{t`m = 2{,}1`}</M></>}
              en={<><M p=":">{t`h = 0.1`}</M> <M>Q</M> is already close to <M p=".">P</M> The triangle is tiny, its ratio is not: <M p=".">{t`m = 2.1`}</M></>} /> },
            { ms: 2500, holdMs: 2500, caption: <T
              de={<><M p=":">{t`h = 0{,}01`}</M> <M>Q</M> liegt fast auf <M p=",">P</M> <M p=".">{t`m = 2{,}01`}</M> Die Sekante dreht sich kaum noch.</>}
              en={<><M p=":">{t`h = 0.01`}</M> <M>Q</M> almost sits on <M p=",">P</M> <M p=".">{t`m = 2.01`}</M> The secant hardly turns any more.</>} /> },
            { ms: 1800, caption: <T
              de={<>Die Gerade, der sich die Sekanten nähern, ist die Tangente (magenta). Ihre Steigung ist <M p=":">2</M> <M p=".">{t`h \to 0 \Rightarrow m \to 2`}</M></>}
              en={<>The line the secants approach is the tangent (magenta). Its slope is <M p=":">2</M> <M p=".">{t`h \to 0 \Rightarrow m \to 2`}</M></>} /> },
          ]}
        >
          {(step, tt) => <SecantFig step={step} t={tt} />}
        </StepPlayer>
  );
}
export function MvtPlayer() {
  const tr = useTr();
  return (
    <StepPlayer
          label={tr('Animation: Sekante parallel verschieben, bis sie die Parabel berührt', 'Animation: shift the secant parallel until it touches the parabola')}
          steps={[
            { ms: 1800, holdMs: 2500, caption: <T
              de={<>Die Sekante durch <M>{t`(1, 1)`}</M> und <M>{t`(3, 9)`}</M> hat die Steigung <M p=":">{t`m = 4`}</M> die mittlere Steigung von <M>{t`f(x) = x^2`}</M> auf <M p=".">{t`[1, 3]`}</M></>}
              en={<>The secant through <M>{t`(1, 1)`}</M> and <M>{t`(3, 9)`}</M> has slope <M p=":">{t`m = 4`}</M> the average slope of <M>{t`f(x) = x^2`}</M> on <M p=".">{t`[1, 3]`}</M></>} /> },
            { ms: 2200, holdMs: 2500, caption: <T
              de={<>Eine Gerade mit derselben Steigung wird nach unten geschoben. Sie schneidet die Kurve noch zweimal (graue Punkte).</>}
              en={<>A line with the same slope is pushed down. It still cuts the curve twice (grey points).</>} /> },
            { ms: 2200, holdMs: 3000, caption: <T
              de={<>Weiter, bis die beiden Schnittpunkte zusammenfallen. Jetzt berührt die Gerade die Kurve in <M p=":">{t`(2, 4)`}</M> eine Tangente, parallel zur Sekante.</>}
              en={<>Further, until the two cut points merge. Now the line touches the curve at <M p=":">{t`(2, 4)`}</M> a tangent, parallel to the secant.</>} /> },
            { ms: 1500, caption: <T
              de={<>Diese Stelle ist <M p=".">c</M> Rechnung: <M p=",">{t`f'(c) = 2c = 4`}</M> also <M p=".">{t`c = 2`}</M></>}
              en={<>This point is <M p=".">c</M> Calculation: <M p=",">{t`f'(c) = 2c = 4`}</M> so <M p=".">{t`c = 2`}</M></>} /> },
          ]}
        >
          {(step, tt) => <div className="ana-a-pad"><MvtFigure step={step} t={tt} /></div>}
        </StepPlayer>
  );
}
export function MulPlayer() {
  const tr = useTr();
  return (
    <StepPlayer
          label={tr('Animation: 2e^{iπ/6} mal 3e^{iπ/3} – erst strecken, dann drehen', 'Animation: 2e^{iπ/6} times 3e^{iπ/3} – first stretch, then turn')}
          steps={[
            { ms: 1100, holdMs: 2800, caption: <T
              de={<>Start: <M>{t`z_1 = 2e^{i\pi/6}`}</M> ist ein Pfeil der Länge <M>2</M> unter dem Winkel <M p=".">{t`\tfrac{\pi}{6}`}</M></>}
              en={<>Start: <M>{t`z_1 = 2e^{i\pi/6}`}</M> is an arrow of length <M>2</M> at the angle <M p=".">{t`\tfrac{\pi}{6}`}</M></>} /> },
            { ms: 1400, holdMs: 2800, caption: <T
              de={<>Mal <M>{t`z_2 = 3e^{i\pi/3}`}</M> (magenta). Zuerst die Länge: <M>2</M> wird <M p=".">{t`2\cdot 3 = 6`}</M> Der Winkel bleibt noch.</>}
              en={<>Times <M>{t`z_2 = 3e^{i\pi/3}`}</M> (magenta). First the length: <M>2</M> becomes <M p=".">{t`2\cdot 3 = 6`}</M> The angle stays for now.</>} /> },
            { ms: 1600, caption: <T
              de={<>Dann drehen um <M p=":">{t`\tfrac{\pi}{3}`}</M> <M p=".">{t`\tfrac{\pi}{6} + \tfrac{\pi}{3} = \tfrac{\pi}{2}`}</M> Ergebnis: <M p=".">{t`6e^{i\pi/2} = 6i`}</M></>}
              en={<>Then turn by <M p=":">{t`\tfrac{\pi}{3}`}</M> <M p=".">{t`\tfrac{\pi}{6} + \tfrac{\pi}{3} = \tfrac{\pi}{2}`}</M> Result: <M p=".">{t`6e^{i\pi/2} = 6i`}</M></>} /> },
          ]}
        >
          {(step, tt) => <div className="ana-a-pad"><MulAnimFig step={step} t={tt} /></div>}
        </StepPlayer>
  );
}
export function CoshPlayer() {
  const tr = useTr();
  return (
    <StepPlayer
          label={tr('Animation: cosh, sinh und tanh aus e hoch x', 'Animation: cosh, sinh and tanh from e to the x')}
          steps={[
            { ms: 600, holdMs: 2400, caption: <T de={<>Die zwei Bausteine: <M>{t`e^x`}</M> steigt nach rechts, <M>{t`e^{-x}`}</M> ist ihr Spiegelbild an der <M>y</M>-Achse.</>} en={<>The two building blocks: <M>{t`e^x`}</M> rises to the right, <M>{t`e^{-x}`}</M> is its mirror image in the <M>y</M>-axis.</>} /> },
            { ms: 1200, holdMs: 2400, caption: <T de={<>Beide halbieren: <M>{t`\tfrac{e^x}{2}`}</M> und <M p=".">{t`\tfrac{e^{-x}}{2}`}</M> Beide gehen durch <M p=".">{t`(0;\, \tfrac12)`}</M></>} en={<>Halve both: <M>{t`\tfrac{e^x}{2}`}</M> and <M p=".">{t`\tfrac{e^{-x}}{2}`}</M> Both pass through <M p=".">{t`(0,\, \tfrac12)`}</M></>} /> },
            { ms: 1600, holdMs: 3000, caption: <T de={<>Addieren: Über jedem <M>x</M> werden die zwei Höhen aufeinandergestapelt. Das gibt <M p=",">{t`\cosh x`}</M> mit dem tiefsten Punkt <M p=".">{t`\tfrac12 + \tfrac12 = 1`}</M></>} en={<>Add: above each <M>x</M> the two heights are stacked. That gives <M p=",">{t`\cosh x`}</M> with the lowest point <M p=".">{t`\tfrac12 + \tfrac12 = 1`}</M></>} /> },
            { ms: 1600, holdMs: 3000, caption: <T de={<>Subtrahieren: <M>{t`\tfrac{e^x}{2} - \tfrac{e^{-x}}{2}`}</M> gibt <M p=",">{t`\sinh x`}</M> durch den Ursprung, links negativ.</>} en={<>Subtract: <M>{t`\tfrac{e^x}{2} - \tfrac{e^{-x}}{2}`}</M> gives <M p=",">{t`\sinh x`}</M> through the origin, negative on the left.</>} /> },
            { ms: 1600, holdMs: 3000, caption: <T de={<>Teilen: <M>{t`\tanh x = \sinh x / \cosh x`}</M> bleibt zwischen <M>-1</M> und <M>1</M> und schmiegt sich an die Geraden <M>{t`y = \pm 1`}</M> an.</>} en={<>Divide: <M>{t`\tanh x = \sinh x / \cosh x`}</M> stays between <M>-1</M> and <M>1</M> and hugs the lines <M p=".">{t`y = \pm 1`}</M></>} /> },
          ]}
        >
          {(step, tt) => <CoshAnimFig step={step} t={tt} />}
        </StepPlayer>
  );
}
function pts(id: MirrorId): [string, string, string, string] {
  const [a, b] = MIRROR[id].P;
  const de = (x: number, y: number) => `(${texNum(x, 'de')};\\ ${texNum(y, 'de')})`, en = (x: number, y: number) => `(${texNum(x, 'en')}, ${texNum(y, 'en')})`;
  return [de(a, b), de(b, a), en(a, b), en(b, a)];
}

function mirrorSteps(id: MirrorId): AnimStep[] {
  const [pd, qd, pe, qe] = pts(id);
  return [
    { ms: 1200, holdMs: 2200, caption: <T de={<>Der Graph der Funktion (blau) und die Spiegelgerade <M>{t`y = x`}</M> (grau).</>} en={<>The graph of the function (blue) and the mirror line <M>{t`y = x`}</M> (grey).</>} /> },
    { ms: 2500, holdMs: 2800, caption: <T de={<>Ein Punkt <M>{pd}</M> wird zu <M p=":">{qd}</M> <M>x</M> und <M>y</M> tauschen. Die Verbindung steht senkrecht auf <M p=".">{t`y = x`}</M></>} en={<>A point <M>{pe}</M> becomes <M p=":">{qe}</M> <M>x</M> and <M>y</M> swap. The connecting line is perpendicular to <M p=".">{t`y = x`}</M></>} /> },
    { ms: 3500, holdMs: 3000, caption: id === 'bruch'
      ? <T de={<>Das machen alle Punkte gleichzeitig: Es entsteht die Umkehrfunktion (magenta). Auch die Asymptoten werden gespiegelt: <M>{t`x = -2`}</M> wird <M p=",">{t`y = -2`}</M> <M>{t`y = 1`}</M> wird <M p=".">{t`x = 1`}</M></>} en={<>All points do this at once: the inverse function appears (magenta). The asymptotes are mirrored too: <M>{t`x = -2`}</M> becomes <M p=",">{t`y = -2`}</M> <M>{t`y = 1`}</M> becomes <M p=".">{t`x = 1`}</M></>} />
      : <T de="Das machen alle Punkte gleichzeitig: Es entsteht der Graph der Umkehrfunktion (magenta)." en="All points do this at once: the graph of the inverse function appears (magenta)." /> },
    { ms: 3000, caption: <T de={<>Definitions- und Wertebereich tauschen die Rollen. Was auf der <M>y</M>-Achse lag (Werte), liegt jetzt auf der <M>x</M>-Achse (erlaubte Eingaben).</>} en={<>Domain and range swap roles. What lay on the <M>y</M>-axis (values) now lies on the <M>x</M>-axis (allowed inputs).</>} /> },
  ];
}
export function MirrorFig() { return <MirrorPlayer steps={mirrorSteps} />; }
