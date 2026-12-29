import type { ComponentType } from 'react';
import { Knoten } from '../new/mech-d/Knoten';
import { Ritter } from '../new/mech-d/Ritter';
import { Stabkraefte } from '../new/mech-d/Stabkraefte';
import { Reibungskegel } from '../new/mech-d/Reibungskegel';
import { KippenGleiten } from '../new/mech-d/KippenGleiten';
import { Leiter } from '../new/mech-d/Leiter';
import { Kettenlinie } from '../new/mech-d/Kettenlinie';
import { SeilreibungElement } from '../new/mech-d/SeilreibungElement';
import { SeilreibungTrommel } from '../new/mech-d/SeilreibungTrommel';
import { Schnittmethode } from '../new/mech-d/Schnittmethode';
import { Balkenelement } from '../new/mech-d/Balkenelement';
import { Verlaeufe } from '../new/mech-d/Verlaeufe';
import { FachwerkMomentan } from '../new/mech-d/FachwerkMomentan';

export const FIGS: Record<string, ComponentType> = {
  'm-knotengleichgewicht': Knoten,
  'm-ritterschnitt': Ritter,
  'm-stabkraefte': Stabkraefte,
  'm-reibungskegel': Reibungskegel,
  'm-kippen-gleiten': KippenGleiten,
  'm-leiter-reibung': Leiter,
  'm-kettenlinie': Kettenlinie,
  'm-seilreibung-herleitung': SeilreibungElement,
  'm-seilreibung-trommel': SeilreibungTrommel,
  'm-schnittmethode': Schnittmethode,
  'm-balkenelement': Balkenelement,
  'm-querkraft-moment': Verlaeufe,
  'm-fachwerk-momentanzentren': FachwerkMomentan,
};
