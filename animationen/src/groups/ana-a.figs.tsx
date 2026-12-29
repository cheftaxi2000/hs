import type { ComponentType } from 'react';
import { StripExplorer } from '../viz/ana/Week1Figures';
import { GapFigure, HorizontalLineTest, IvtFigure, LimitExplorer, TransformExplorer } from '../viz/ana/W3Figures';
import { ProductArea, TangentZoom } from '../viz/ana/W4Figures';
import { ComplexExplorer } from '../viz/ana/Week5Figures';
import { EulerCircle, RootsExplorer } from '../viz/ana/W6Figures';
import { GrowthRace, RootBuilder } from '../viz/ana/W7Figures';
import { BisectPlayer, CoshPlayer, HalfPlayer, HarmPlayer, MbPlayer, MirrorFig, MulPlayer, MvtPlayer, SecantPlayer, SinPlayer } from '../new/ana-a/Players';
import { ChainFig } from '../new/ana-a/ChainFig';

export const FIGS: Record<string, ComponentType> = {
  'a-epsilon-streifen': StripExplorer,
  'a-monoton-beschraenkt': MbPlayer,
  'a-geometrische-reihe': HalfPlayer,
  'a-harmonische-reihe': HarmPlayer,

  'a-sinx-durch-x': SinPlayer,
  'a-grenzwert-links-rechts': LimitExplorer,

  'a-zwischenwertsatz': IvtFigure,
  'a-bisektion': BisectPlayer,
  'a-transformationen': TransformExplorer,
  'a-umkehrfunktion': MirrorFig,
  'a-injektiv-surjektiv': HorizontalLineTest,
  'a-asymptoten': GapFigure,

  'a-sekante-tangente': SecantPlayer,
  'a-tangente-zoom': TangentZoom,
  'a-produktregel': ProductArea,
  'a-kettenregel': ChainFig,

  'a-mittelwertsatz': MvtPlayer,
  'a-komplexe-zahlen': ComplexExplorer,

  'a-komplexe-multiplikation': MulPlayer,
  'a-eulerformel': EulerCircle,
  'a-einheitswurzeln': RootsExplorer,

  'a-hyperbelfunktionen': CoshPlayer,
  'a-wachstum': GrowthRace,
  'a-nullstellen-paare': RootBuilder,
};
