import type { ComponentType } from 'react';
import * as S from '../new/mech-b/schritte';
import { DreiKraefte, Parallelverschiebung, Reduktion } from '../new/mech-b/Neu';
import { K1Matchbox } from '../viz/force/K1Matchbox';
import { K2Fern } from '../viz/force/K2Fern';
import { K2Where } from '../viz/force/K2Where';
import { SystemExplorer } from '../viz/force/K3SystemFigure';
import { CellsFigure } from '../viz/force/K4CellsFigure';
import { PatchFigure } from '../viz/force/K4PatchFigure';
import { PowerExplorer } from '../viz/force/K5Power';
import { NormalForceFigure } from '../viz/force/K5Figures';
import { LeverFigure, WheelPower } from '../viz/force/K6Figures';
import {
  AxisMomentExplorer, CoupleExplorer, DiscFigure, EquivExplorer, LinkageExplorer, ParallelExplorer,
  SeesawExplorer, SingleForceExplorer,
} from '../viz/statik/StatikFigures';

export const FIGS: Record<string, ComponentType> = {
  'm-angriffspunkt': K1Matchbox,
  'm-resultierende': S.Resultante,
  'm-reaktion': S.Reaktion,
  'm-gegenkraft': K2Where,
  'm-fernkraft': K2Fern,
  'm-freischneiden': S.Freischneiden,
  'm-systemgrenze': SystemExplorer,
  'm-gewicht-volumen': S.Volumengewicht,
  'm-streckenlast': S.Streckenlast,
  'm-zellen': CellsFigure,
  'm-flaechenlast': PatchFigure,

  'm-leistung-warum': S.LeistungWarum,
  'm-leistung': PowerExplorer,
  'm-normalkraft': NormalForceFigure,
  'm-moment-entsteht': S.MomentEntsteht,
  'm-hebel': LeverFigure,
  'm-rad': WheelPower,
  'm-bezugspunkt': S.Bezugspunkt,
  'm-gesamtleistung': S.Gesamtleistung,
  'm-leiter-leistung': S.Leiter,

  'm-testbewegung': S.Testbewegungen,
  'm-aequivalenz': EquivExplorer,
  'm-halbkreis': S.Halbkreis,
  'm-wuerfelmoment': S.Wuerfelmoment,
  'm-achsbeweis': S.Achsmomentbeweis,
  'm-achsmoment': AxisMomentExplorer,
  'm-bezugswechsel': S.Bezugswechsel,
  'm-einzelkraft': SingleForceExplorer,
  'm-gelenk': LinkageExplorer,
  'm-zweikraefte': S.ZweiKraefte,
  'm-parallelverschiebung': Parallelverschiebung,
  'm-parallel': ParallelExplorer,
  'm-paar': CoupleExplorer,
  'm-wippe': SeesawExplorer,
  'm-dreikraefte': DreiKraefte,
  'm-scheibe': DiscFigure,
  'm-wuerfelgg': S.Wuerfelgleichgewicht,
  'm-waage': S.Waage,
  'm-reduktion': Reduktion,
};
