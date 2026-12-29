import { lazy, type ComponentType } from 'react';
import { CycloidSteps, CycloidVelocity } from '../new/ana-b/W8';
import { PartialSteps, SubstitutionSteps } from '../new/ana-b/W10';
import { ArcLength, ConvergenceRadius, PolarArea } from '../new/ana-b/W11';
import { Taylor } from '../new/ana-b/W12';
import { Improper } from '../new/ana-b/W14';
import { CurvatureCircle, Fundamental, RiemannSums } from '../new/ana-b/W9';

// three.js wird nur für die beiden 3D-Figuren geladen
const DiskLazy = lazy(() => import('../new/ana-b/Solids').then((m) => ({ default: m.DiskSteps })));
const ShellLazy = lazy(() => import('../new/ana-b/Solids').then((m) => ({ default: m.ShellSteps })));
// Hülle nötig: die Registry lädt selbst verzögert und erwartet hier eine Funktionskomponente
const DiskSteps = () => <DiskLazy />;
const ShellSteps = () => <ShellLazy />;

export const FIGS: Record<string, ComponentType> = {
  'a-zykloide': CycloidSteps,
  'a-geschwindigkeitsvektor': CycloidVelocity,
  'a-kruemmungskreis': CurvatureCircle,
  'a-riemannsummen': RiemannSums,
  'a-hauptsatz': Fundamental,
  'a-partielle-integration': PartialSteps,
  'a-substitution': SubstitutionSteps,
  'a-polarflaeche': PolarArea,
  'a-bogenlaenge': ArcLength,
  'a-konvergenzradius': ConvergenceRadius,
  'a-taylor': Taylor,
  'a-scheiben': DiskSteps,
  'a-schalen': ShellSteps,
  'a-uneigentlich': Improper,
};
