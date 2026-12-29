import type { ComponentType } from 'react';
import { CenterFig, HoleFig, LoadFig } from '../new/mech-c/Fig7';
import { InclineFig, RodsFig } from '../new/mech-c/Fig8';
import { BeamFig, StandFig, SupportsFig } from '../new/mech-c/Fig9';
import { ArchFig, LadderFig } from '../new/mech-c/Fig10';

export const FIGS: Record<string, ComponentType> = {
  'm-kraeftemittelpunkt': CenterFig,
  'm-ersatzkraft': LoadFig,
  'm-schwerpunkt-loch': HoleFig,
  'm-virtuelle-bewegung': InclineFig,
  'm-hauptsatz-zwei-staebe': RodsFig,
  'm-lagertypen': SupportsFig,
  'm-balken-lagerkraefte': BeamFig,
  'm-standfestigkeit': StandFig,
  'm-dreigelenkbogen': ArchFig,
  'm-stehleiter': LadderFig,
};
