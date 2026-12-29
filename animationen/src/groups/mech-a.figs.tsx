import type { ComponentType } from 'react';
import { ZylinderHerleitung, KugelHerleitung, ZylinderBasisAnim } from '../new/mech-a/schritte1';
import { GeschwindigkeitHerleitung, ERhoAbleitung, KreisbewegungAnim } from '../new/mech-a/schritte2';
import { SdpgBeweis, TranslationAnim, AchseRuht, KreisbewegungBeweis, GleicheOmega, WuerfelRotation, RollenAchse, KreiselungBeweis } from '../new/mech-a/schritte3a';
import { PlatteAllgemein, WuerfelAllgemein, ZentralachseAnim, WuerfelSchraube, EbeneOmega, LeiterZentrum, PlanetenHerleitung } from '../new/mech-a/schritte3b';
import { SecantDemo, HelixVelocity, CurvilinearVelocity } from '../viz/VelocityFigures';
import { RotationField } from '../viz/CircleFigures';
import { CircleComponents } from '../viz/CircleComponents';
import { SdpgDemo, LadderDemo } from '../viz/RigidFigures';
import { TranslationDemo, SliderCrank } from '../viz/TranslationFigures';
import { RotationExplorer, FootDemo } from '../viz/RotationFigures';
import { RollingWheel } from '../viz/RollingFigures';
import { KreiselExplorer } from '../viz/KreiselFigures';
import { RideDemo, FieldDemo } from '../viz/GeneralFigures';
import { InvariantExplorer, ScrewExplorer } from '../viz/ScrewFigures';
import { CentreDemo, WheelRays } from '../viz/PlaneFigures';
import { PolodeDemo } from '../viz/PolodeFigure';
import { PlanetaryGear } from '../viz/PlanetaryFigures';
import { ParallelogramDemo } from '../viz/ParallelogramFigures';
import { CoordinateExplorer } from '../viz/CoordinateExplorer';
import { DotDemo, CrossDemo, PositionVectorFigure } from '../viz/VectorFigures';

/* Zwei Ansichten desselben Werkzeugs: einmal die Koordinaten selbst, einmal die lokale Basis in M. */
const KoordinatenErkunden = () => <CoordinateExplorer initialMode="cyl" />;
const LokaleBasis = () => <CoordinateExplorer initialMode="cyl" basis phiDeg={70} z0={1.5} />;

export const FIGS: Record<string, ComponentType> = {
  'm-koordinaten': KoordinatenErkunden,
  'm-zylinderkoordinaten': ZylinderHerleitung,
  'm-kugelkoordinaten': KugelHerleitung,
  'm-zylinderbasis': ZylinderBasisAnim,
  'm-lokale-basis': LokaleBasis,
  'm-ortsvektor': PositionVectorFigure,
  'm-skalarprodukt': DotDemo,
  'm-kreuzprodukt': CrossDemo,
  'm-sekante': SecantDemo,
  'm-geschwindigkeitsvektor': GeschwindigkeitHerleitung,
  'm-schraubenlinie': HelixVelocity,
  'm-ableitung-basisvektor': ERhoAbleitung,
  'm-geschwindigkeit-zylindrisch': CurvilinearVelocity,
  'm-kreisbewegung-komponenten': CircleComponents,
  'm-winkelgeschwindigkeit': KreisbewegungAnim,
  'm-drehfeld': RotationField,
  'm-sdpg-beweis': SdpgBeweis,
  'm-sdpg': SdpgDemo,
  'm-leiter': LadderDemo,
  'm-translation-beweis': TranslationAnim,
  'm-translation': TranslationDemo,
  'm-kurbeltrieb': SliderCrank,
  'm-ruhende-achse': AchseRuht,
  'm-kreisbahn': KreisbewegungBeweis,
  'm-gleiche-winkelgeschwindigkeit': GleicheOmega,
  'm-rotation': RotationExplorer,
  'm-bezugspunkt-achse': FootDemo,
  'm-wuerfel-rotation': WuerfelRotation,
  'm-rollen-achse': RollenAchse,
  'm-rollen-gleiten': RollingWheel,
  'm-kreiselung-beweis': KreiselungBeweis,
  'm-kreisel': KreiselExplorer,
  'm-allgemeine-bewegung': PlatteAllgemein,
  'm-mitfahren': RideDemo,
  'm-geschwindigkeitsfeld': FieldDemo,
  'm-wuerfel-allgemein': WuerfelAllgemein,
  'm-invarianten': InvariantExplorer,
  'm-zentralachse': ZentralachseAnim,
  'm-schraubung': ScrewExplorer,
  'm-wuerfel-schraubung': WuerfelSchraube,
  'm-ebene-bewegung': EbeneOmega,
  'm-momentanzentrum': CentreDemo,
  'm-leiter-momentanzentrum': LeiterZentrum,
  'm-rad-momentanzentrum': WheelRays,
  'm-polbahnen': PolodeDemo,
  'm-planetengetriebe-herleitung': PlanetenHerleitung,
  'm-planetengetriebe': PlanetaryGear,
  'm-gelenkparallelogramm': ParallelogramDemo,
};
