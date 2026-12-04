#import "lib.typ": *

= Chemical Equilibrium

#lec(12, [Chemical equilibrium], [15.1–15.7, 19.7])

#lecture[So far a reaction ran "from left to right" until a reactant was used up. In reality almost every reaction also runs backwards. Once enough product has formed, the reverse reaction becomes just as fast as the forward one, and from then on the concentrations stop changing: the system has reached *chemical equilibrium*. This chapter asks where that equilibrium lies (the equilibrium constant $K$), how to tell from which side a mixture approaches it (the reaction quotient $Q$), and how it responds when we disturb it (Le Châtelier).]

== Dynamic equilibrium

#idea[A reaction #ce("A <=> B") consists of two reactions that run *at the same time*: the forward reaction A → B and the reverse reaction B → A. The double arrow ⇌ says exactly this.]

Example: #ce("H2(g) + I2(g) <=> 2 HI(g)").
- *At the start* there is only #ce("H2") and #ce("I2"): only the forward reaction runs.
- *As soon as some HI exists*, the reverse reaction starts, at first slowly.
- *The more HI forms*, the faster the reverse reaction and the slower the forward reaction (less #ce("H2") and #ce("I2") left), until both are equally fast.

#fgs(("c12_approach_a", "c12_approach_b"), [#ce("H2 + I2 <=> 2 HI") at 448 °C, starting from both sides with the same atoms (left: 1 M #ce("H2") + 1 M #ce("I2"); right: 2 M HI). After a while all concentrations stay constant, and both experiments end in the *same* equilibrium: [HI] = 1.56 M, [#ce("H2")] = [#ce("I2")] = 0.22 M.])

The two diagrams, element by element:
- *Axes:* concentration against time.
- *Left:* [HI] rises from zero, [#ce("H2")] and [#ce("I2")] fall (they are equal throughout, since they react 1:1). The changes become slower and stop at the dashed line.
- *Right:* starting from pure HI, the reverse reaction does the work: [HI] falls and [#ce("H2")] = [#ce("I2")] rise.
- Both end at the same values. The equilibrium does not depend on the side from which it is approached, only on the total amounts of atoms (and on $T$).

#fg("c12_rates", [Forward and reverse rates for a simple reaction A ⇌ B. The forward rate falls because A is used up, the reverse rate rises because B accumulates. At equilibrium they are equal.], w: 64%)

#defn[Chemical equilibrium][The state in which the forward and the reverse reaction run at the *same rate*:
$ "rate"_"forward" = "rate"_"reverse" $
Consequently the concentrations of all substances no longer change.]

#remember[*Equilibrium is dynamic.* The reaction does *not* stop: molecules still react in both directions, millions of times per second, but every A that becomes B is balanced by a B that becomes A. Only the *net* change is zero.

*Equal rates, not equal concentrations.* At equilibrium the concentrations are constant, but in general not equal to each other.]

#check[Does every reaction reach equilibrium after some time?][In a *closed* system (nothing added or removed), yes, in principle. But "some time" can be extremely long: a mixture of #ce("H2") and #ce("O2") at room temperature is far from equilibrium and stays so for years, because the reaction is kinetically blocked (Chapter 11). In an open system (a burning candle, a living cell) substances keep entering and leaving, and no equilibrium is reached.]

== The equilibrium constant

=== Law of mass action

If both directions are *elementary* steps, their rate laws follow from the coefficients (Chapter 11). For $alpha A + beta B <=> gamma C + delta D$:

#why[the equilibrium constant from the rates][
  At equilibrium the two rates are equal:
  $ "rate"_"forward" = "rate"_"reverse" $
  $ k_f [A]^alpha [B]^beta = k_r [C]^gamma [D]^delta $
  Sort constants to the left, concentrations to the right:
  $ k_f / k_r = ([C]^gamma [D]^delta)/([A]^alpha [B]^beta) $
  The left side is a ratio of two constants, so the right side is constant as well: this is the equilibrium constant $K_c = k_f\/k_r$.]

The result holds for *every* reaction, also for multistep mechanisms (then $K$ is the product of the $k_f\/k_r$ ratios of all steps). The derivation via rates is only the simplest way to see it; thermodynamics gives the general proof (Section 12.6).

#formula[Equilibrium constant $K_c$ (law of mass action)][
  For $alpha A + beta B <=> gamma C + delta D$, with the concentrations *at equilibrium*:
  $ K_c = ([C]^gamma [D]^delta)/([A]^alpha [B]^beta) $
  Products in the numerator, reactants in the denominator, each raised to the power of its *stoichiometric coefficient*. (Unlike the orders of a rate law, these exponents are *always* the coefficients.)]

#formula[Equilibrium constant $K_p$ (gases)][
  With the partial pressures at equilibrium (in bar):
  $ K_p = (P_C^gamma P_D^delta)/(P_A^alpha P_B^beta) $]

*Units.* Strictly, every concentration is divided by the standard concentration $1$ M and every pressure by $1$ bar, so $K$ is a *pure number*: this is the convention of the course and the textbook. If you keep the units, $K_c$ has the unit $"M"^(Delta n)$ and $K_p$ the unit $"bar"^(Delta n)$, with $Delta n = (gamma + delta) - (alpha + beta)$; for $Delta n = 0$ both are dimensionless anyway.

=== Converting between $K_p$ and $K_c$

#why[$K_p = K_c (R T)^(Delta n)$][
  For an ideal gas, $P_i = (n_i\/V) R T = [i] R T$. Insert in $K_p$:
  $ K_p = (([C] R T)^gamma ([D] R T)^delta)/(([A] R T)^alpha ([B] R T)^beta) $
  $ K_p = ([C]^gamma [D]^delta)/([A]^alpha [B]^beta) dot (R T)^((gamma + delta) - (alpha + beta)) $
  $ K_p = K_c (R T)^(Delta n) $]

#formula[Relation between $K_p$ and $K_c$][
  $ K_p = K_c (R T)^(Delta n), quad Delta n = n_"gas, products" - n_"gas, reactants" $
  *Here $R = 0.08314 thin "L" thin "bar" thin "mol"^(-1) thin "K"^(-1)$* (pressures in bar, concentrations in mol/L), or $R = 0.08206 thin "L" thin "atm" thin "mol"^(-1) thin "K"^(-1)$ for pressures in atm. $T$ in kelvin. Count only *gaseous* species in $Delta n$.]

#mistake[
  - Using $R = 8.314 thin "J" thin "mol"^(-1) thin "K"^(-1)$ in $K_p = K_c (R T)^(Delta n)$ is wrong: $R T$ must turn mol/L into bar, so $R$ must carry the units L bar/(mol K). (The value $8.314$ belongs in energy formulas such as $Delta G = Delta G° + R T ln Q$.)
  - For $Delta n = 0$ (e.g. #ce("H2 + I2 <=> 2 HI")) $K_p = K_c$; no conversion needed.]

#ex[$K_p$ to $K_c$ for the ammonia synthesis][
  For #ce("N2(g) + 3 H2(g) <=> 2 NH3(g)") let $K_p = 1.5 times 10^(-5)$ at $773$ K. Find $K_c$.
  #step[$Delta n$.] $Delta n = 2 - (1 + 3) = -2$.
  #step[Solve for $K_c$.]
  $ K_c = K_p / (R T)^(Delta n) = K_p (R T)^2 $
  $ R T = 0.08314 dot 773 = 64.3 $
  $ K_c = 1.5 times 10^(-5) dot 64.3^2 = 1.5 times 10^(-5) dot 4.13 times 10^3 = 0.062 $]

=== What the size of $K$ says

#table(columns: (auto, 1fr), align: (center, left),
  [*$K$*], [*meaning*],
  [$K >> 1$], [numerator ≫ denominator: at equilibrium mostly *products*. "The equilibrium lies on the *right*."],
  [$K approx 1$], [comparable amounts of reactants and products.],
  [$K << 1$], [mostly *reactants*. "The equilibrium lies on the *left*."])

$K$ says *where* the equilibrium lies, not *how fast* it is reached. That is a question of kinetics (catalysts, temperature).

=== Rules for combining $K$

#formula[Manipulating equilibrium equations][
  If #ce("A <=> B") has $K_1$ and #ce("B <=> C") has $K_2$:
  #table(columns: 3, stroke: none, align: (left, left, left),
    [reverse:], [#ce("B <=> A")], [$K = 1 \/ K_1$],
    [multiply by $n$:], [#ce("3 A <=> 3 B")], [$K = K_1^3$ (in general $K_1^n$, also $n = 1\/2$)],
    [add equations:], [#ce("A <=> C")], [$K = K_1 dot K_2$])]

Why: reversing swaps numerator and denominator; multiplying the coefficients by $n$ raises every concentration, hence $K$, to the power $n$; adding equations multiplies the two quotients, and the intermediate B cancels.

=== Heterogeneous equilibria

#defn[Homogeneous and heterogeneous equilibrium][*Homogeneous:* all substances in the same phase (e.g. all gases). *Heterogeneous:* more than one phase.]

#remember[*Pure solids and pure liquids do not appear in $K$ (and $Q$).* Their "concentration" (density divided by molar mass) is fixed; it is not changed by how much of the solid is present. Formally their activity is $1$. Example:
  #rxn("C(s) + O2(g) <=> CO2(g)")
  $ K_c = [ce("CO2")]/[ce("O2")] $
  Solvent water in dilute solutions is treated in the same way.]

== The reaction quotient $Q$

#defn[Reaction quotient][The same expression as $K$, but with the concentrations (or pressures) *at any moment*, not necessarily at equilibrium:
$ Q_c = ([C]^gamma [D]^delta)/([A]^alpha [B]^beta), quad Q_p = (P_C^gamma P_D^delta)/(P_A^alpha P_B^beta) $
At equilibrium, and only there, $Q = K$.]

#fg("c12_QK", [Comparing $Q$ with $K$ tells in which direction the reaction will run. $Q$ always moves towards $K$.])

- *$Q = K$:* the system is at equilibrium; nothing changes.
- *$Q < K$:* fewer products than at equilibrium. The *forward* reaction is faster, products form: $A + B -> C + D$, until $Q$ has grown to $K$.
- *$Q > K$:* more products than at equilibrium. The *reverse* reaction is faster: $A + B <- C + D$, until $Q$ has fallen to $K$.

#mistake[Compare like with like: $Q_p$ (from partial pressures) with $K_p$, $Q_c$ (from concentrations) with $K_c$. If only $K_c$ is given, convert first, $K_p = K_c (R T)^(Delta n)$.]

#ex[Which way does it go?][
  For #ce("N2(g) + 3 H2(g) <=> 2 NH3(g)") at $773$ K, $K_p = 1.5 times 10^(-5)$. A mixture contains $P_(ce("NH3")) = 0.20$ bar, $P_(ce("N2")) = 2.0$ bar, $P_(ce("H2")) = 5.0$ bar. In which direction does the reaction proceed?
  $ Q_p = (P_(ce("NH3"))^2)/(P_(ce("N2")) P_(ce("H2"))^3) $
  $ Q_p = (0.20^2)/(2.0 dot 5.0^3) = (0.040)/(250) = 1.6 times 10^(-4) $
  $Q_p = 1.6 times 10^(-4) > K_p = 1.5 times 10^(-5)$: too much product. The reverse reaction wins, #ce("NH3") decomposes until $Q_p = K_p$.]

== Calculating equilibrium concentrations: the ICE table

#recipe[ICE table (Initial, Change, Equilibrium)][
  + Write the balanced equation and under it three rows: *I*#h(0pt)nitial concentrations, *C*#h(0pt)hange, *E*#h(0pt)quilibrium concentrations.
  + Fill in what is known (usually the initial values; sometimes one equilibrium value).
  + Express the changes with *one* unknown $x$, using the coefficients: if #ce("H2") changes by $-x$, then #ce("I2") changes by $-x$ and HI by $+2x$.
  + Equilibrium row = initial + change.
  + Insert the equilibrium row in $K$ and solve: either for $K$ (if $x$ is known) or for $x$ (if $K$ is known). Of the solutions of the equation, keep only the one that gives no negative concentration.]

#ex[$K_c$ from one measured concentration (Exercise 12, problem 5)][
  A vessel containing $1.000 times 10^(-3)$ M #ce("H2") and $2.000 times 10^(-3)$ M #ce("I2") is heated to 448 °C. At equilibrium, [HI] $= 1.87 times 10^(-3)$ M. Calculate $K_c$ for #ce("H2(g) + I2(g) <=> 2 HI(g)").
  #align(center, table(columns: 4, align: center,
    [($10^(-3)$ M)], [#ce("H2")], [#ce("I2")], [HI],
    [initial], [$1.000$], [$2.000$], [$0$],
    [change], [$-x$], [$-x$], [$+2x$],
    [equilibrium], [$1.000 - x$], [$2.000 - x$], [$2x = 1.87$]))
  #step[Find $x$] from the known equilibrium value of HI:
  $ 2x = 1.87 times 10^(-3) "M" $
  $ x = 0.935 times 10^(-3) "M" $
  #step[Equilibrium concentrations.]
  $ [ce("H2")] = (1.000 - 0.935) times 10^(-3) "M" = 0.065 times 10^(-3) "M" $
  $ [ce("I2")] = (2.000 - 0.935) times 10^(-3) "M" = 1.065 times 10^(-3) "M" $
  #step[Equilibrium constant.]
  $ K_c = [ce("HI")]^2/([ce("H2")][ce("I2")]) $
  $ K_c = (1.87 times 10^(-3))^2/(0.065 times 10^(-3) dot 1.065 times 10^(-3)) $
  $ K_c = (3.50 times 10^(-6))/(6.92 times 10^(-8)) = 50.5 $
  ($Delta n = 0$, so the units cancel.) $K_c$ is large: at 448 °C the equilibrium lies on the side of HI.]

== Le Châtelier's principle

#law[Le Châtelier's principle][If a system at equilibrium is disturbed by a change in concentration, pressure (volume) or temperature, the equilibrium shifts in the direction that *partly counteracts* the disturbance.]

The principle is a rule of thumb. Behind it there is always the same argument: the disturbance makes $Q != K$ (or, for temperature, changes $K$), and the reaction runs until $Q = K$ again.

=== 1. Change in concentration

#fgs(("c12_bars0", "c12_bars1", "c12_bars2"), [#ce("A + B <=> C") with $K_c = 2$. Left: equilibrium. Middle: B is added, $Q < K$. Right: the forward reaction consumes part of the added B (and some A) and forms C until $Q = K$ again. Dashed: the values before the step.])

The three panels, element by element:
- *Left:* equilibrium, $Q = 2.00\/(1.00 dot 1.00) = 2 = K$.
- *Middle:* [B] is raised from 1.00 to 2.00 M. Now $Q = 2.00\/(1.00 dot 2.00) = 1 < K$: the forward reaction is faster.
- *Right:* the forward reaction converts $x = 0.31$ M of A and B into C. New equilibrium: $Q = 2.31\/(0.69 dot 1.69) = 2.0 = K$. The added B is *partly* used up; [B] stays higher than before (1.69 M instead of 1.00 M).

#formula[Concentration changes][
  - Adding a reactant or removing a product: $Q < K$, shift to the *right* (more products).
  - Adding a product or removing a reactant: $Q > K$, shift to the *left* (more reactants).
  $K$ itself does *not* change.]

#fg("c12_h2added", [#ce("N2 + 3 H2 <=> 2 NH3"): at the grey line #ce("H2") is added. #ce("H2") and #ce("N2") are partly consumed, #ce("NH3") is formed, until a new equilibrium is established with the same $K_p$.], w: 70%)

Read the diagram from left to right: constant partial pressures (equilibrium); a jump in $P_(ce("H2"))$ (the disturbance); in the shaded region #ce("H2") falls back a bit, #ce("N2") falls, #ce("NH3") rises; then everything is constant again. This is how industry pushes the yield of ammonia up: excess of a reactant, and continuous removal of #ce("NH3") by condensation.

=== 2. Change in pressure (volume)

#fg("c12_pressure", [#ce("2 A <=> A2"): halving the volume doubles all partial pressures. The system responds by forming particles that take up less room: two A combine to one #ce("A2"), and the total number of gas particles (and hence the pressure) falls again.])

#formula[Pressure changes by changing the volume][
  - Volume *decreases* (pressure increases): shift to the side with *fewer* moles of gas.
  - Volume *increases* (pressure decreases): shift to the side with *more* moles of gas.
  - Equal numbers of moles of gas on both sides ($Delta n = 0$): no shift.
  $K$ does not change.]

#why[with $Q$][
  For #ce("2 A <=> A2"): $Q_p = P_(ce("A2"))\/P_A^2$. Halving $V$ doubles every partial pressure:
  $ Q_p' = (2 P_(ce("A2")))/(2 P_A)^2 = (2)/(4) dot P_(ce("A2"))/P_A^2 = 1/2 K_p $
  $Q_p' < K_p$: the reaction runs to the right, towards fewer particles.]

#remember[*Adding an inert gas* (e.g. a noble gas) at *constant volume* raises the total pressure but leaves every partial pressure (and concentration) unchanged: $Q$ stays equal to $K$, there is *no* shift at all. Only changes of the *partial pressures* of the reacting gases matter. (At constant *total* pressure, adding inert gas expands the volume and acts like a volume increase.)]

=== 3. Change in temperature

Concentration and pressure changes move the system *along* a fixed $K$. A change in temperature is different: it *changes $K$ itself*.

#formula[Temperature changes: treat heat as a reactant or product][
  - *Endothermic* ($Delta H° > 0$): $A + "heat" <=> B$. Heating shifts to the *right* ($K$ increases), cooling shifts to the *left* ($K$ decreases).
  - *Exothermic* ($Delta H° < 0$): $A <=> B + "heat"$. Heating shifts to the *left* ($K$ decreases), cooling shifts to the *right* ($K$ increases).]

#fg("c12_KT", [Temperature dependence of $K$. Heating favours the endothermic direction.], w: 60%)

#why[why heating favours the endothermic direction (kinetic view)][
  From Chapter 11, for an elementary reaction:
  $ K = k_f/k_r = (A_f e^(-E_a^"fwd"\/(R T)))/(A_r e^(-E_a^"rev"\/(R T))) $
  $ K = A_f/A_r dot e^(-(E_a^"fwd" - E_a^"rev")\/(R T)) $
  With $E_a^"rev" = E_a^"fwd" - Delta E$:
  $ K = A_f/A_r dot e^(-Delta E\/(R T)) $
  *Exothermic* ($Delta E < 0$): the reverse barrier is the higher one. Heating speeds up the reaction with the higher barrier more (Chapter 11: higher $E_a$, stronger temperature dependence), so $k_r$ grows faster than $k_f$ and $K$ falls. In the formula: $-Delta E\/(R T) > 0$ becomes smaller as $T$ rises.
  *Endothermic*: the other way round, $K$ rises.]

#everyday[*The ammonia dilemma.* #ce("N2 + 3 H2 <=> 2 NH3") is exothermic ($Delta H° = -92$ kJ) and reduces the number of gas molecules from 4 to 2. Le Châtelier says: low temperature and high pressure give the most ammonia. But at low temperature the reaction is far too slow, even with a catalyst. The Haber–Bosch process is therefore a compromise: about 400–500 °C (fast enough, with an iron catalyst), 150–300 bar (to push the equilibrium back to the right), and continuous removal of the ammonia. The catalyst does not change the equilibrium yield; it only makes it possible to work at a temperature where the yield is still acceptable.]

== Free energy and the equilibrium constant

#fg("c12_G", [Free energy $G$ of a reaction mixture as a function of its composition, from pure reactants (left) to pure products (right). Because mixing lowers $G$, the curve has a minimum in between: the equilibrium mixture. From any other composition the reaction runs downhill towards it.], w: 66%)

The diagram, element by element:
- *Horizontal axis:* composition, from pure reactants to pure products. *Vertical axis:* the free energy $G$ of the whole mixture.
- At constant $T$ and $P$ a system runs to lower $G$ (Chapter 5). The *slope* of the curve at the current composition is the reaction free energy $Delta G$: negative on the left of the minimum (the forward reaction is spontaneous), positive on the right (the reverse reaction is spontaneous).
- At the *minimum* the slope is zero: $Delta G = 0$. That is the equilibrium, and there $Q = K$.
- The difference between the end points is the standard free energy $Delta G°$ (pure products minus pure reactants). It decides where the minimum lies: the more negative $Delta G°$, the further right.

#formula[Free energy under any conditions][
  $ Delta G = Delta G° + R T ln Q $
  $R = 8.314 thin "J" thin "mol"^(-1) thin "K"^(-1)$, $T$ in K. $Delta G°$ is the free energy change with all substances in their *standard states* (gases at 1 bar, solutes at 1 M, pure solids and liquids) at the temperature $T$; tables list it for 25 °C. $Q$ is formed with pressures in bar (gases) and concentrations in M (solutes).]

#why[$K = e^(-Delta G° \/ (R T))$][
  At equilibrium $Delta G = 0$ and $Q = K$:
  $ 0 = Delta G° + R T ln K $
  $ ln K = -(Delta G°)/(R T) $
  $ K = e^(-Delta G°\/(R T)) $]

#formula[All the faces of $K$][
  $ K = ([C]^gamma [D]^delta)/([A]^alpha [B]^beta) = k_f/k_r = e^(-Delta G°\/(R T)) $
  - $Delta G° < 0$: $K > 1$, products favoured. $Delta G° > 0$: $K < 1$, reactants favoured.
  - For gas reactions, $e^(-Delta G°\/(R T))$ gives $K_p$ (pressures in bar); for reactions in solution, $K_c$.
  - *$K$ changes only with temperature.* Concentration, pressure, volume and catalysts do not change it.]

#why[the van 't Hoff equation (temperature dependence of $K$)][
  Combine $Delta G° = -R T ln K$ with $Delta G° = Delta H° - T Delta S°$ (Chapter 5):
  $ -R T ln K = Delta H° - T Delta S° $
  $ ln K = -(Delta H°)/(R T) + (Delta S°)/R $
  A plot of $ln K$ against $1\/T$ is a straight line with slope $-Delta H°\/R$, exactly like the Arrhenius plot. For $Delta H° > 0$ the slope is negative, so $K$ grows as $T$ rises (as $1\/T$ falls): the thermodynamic proof of the Le Châtelier rule for temperature.]

#remember[*A catalyst does not change $K$.* It does not touch $Delta G°$ (start and end states are the same) and speeds up the forward and the reverse reaction equally. Equilibrium is reached faster; its position is unchanged.]

#ex[$K$ and $Delta G$ for the ammonia synthesis][
  For #ce("N2(g) + 3 H2(g) <=> 2 NH3(g)") at $298$ K, $Delta G° = -33.3$ kJ (from tables: $2 dot Delta G_f°(ce("NH3"))$). (a) Calculate $K$. (b) Calculate $Delta G$ for $P_(ce("N2")) = 1.0$ bar, $P_(ce("H2")) = 3.0$ bar, $P_(ce("NH3")) = 0.50$ bar.
  #step[(a)]
  $ (Delta G°)/(R T) = (-33.3 times 10^3 "J/mol")/(8.314 thin "J" thin "mol"^(-1) thin "K"^(-1) dot 298 "K") = -13.4 $
  $ K = e^(13.4) = 6.8 times 10^5 $
  #step[(b)]
  $ Q = (P_(ce("NH3"))^2)/(P_(ce("N2")) P_(ce("H2"))^3) = (0.50^2)/(1.0 dot 3.0^3) = 9.26 times 10^(-3) $
  $ R T ln Q = 8.314 dot 298 dot ln(9.26 times 10^(-3)) "J/mol" = -11.6 "kJ/mol" $
  $ Delta G = Delta G° + R T ln Q = -33.3 - 11.6 = -44.9 "kJ/mol" $
  $Delta G < 0$: under these conditions the forward reaction is spontaneous. (Consistent: $Q = 9.3 times 10^(-3) < K$.)]

#problems()

#prob(fig: "c12_ex0", fw: 5.0cm)[Energy profile and $K$ (Exercise 12, problem 0)][
  (a) Based on the energy profile, predict whether $k_f > k_r$ or $k_f < k_r$. (b) Predict whether the equilibrium constant is greater or less than 1.
][
  (a) The products lie *below* the reactants (exothermic, $Delta E < 0$), so the reverse barrier is higher: $E_a^"rev" = E_a^"fwd" - Delta E > E_a^"fwd"$. With comparable frequency factors, $k_f > k_r$.
  (b) $K = k_f\/k_r > 1$: the equilibrium lies on the side of the products.
]

#prob[Manipulating $K$ (Exercise 12, problem 1)][
  For #ce("2 NO(g) + Br2(g) <=> 2 NOBr(g)"), $K_c = 1.3 times 10^(-2)$ at $1000$ K. (a) Does the equilibrium favour NO and #ce("Br2"), or NOBr? (b) Calculate $K_c$ for #ce("2 NOBr(g) <=> 2 NO(g) + Br2(g)"). (c) Calculate $K_c$ for #ce("NOBr(g) <=> NO(g) + 1/2 Br2(g)").
][
  (a) $K_c = 1.3 times 10^(-2) < 1$: the equilibrium lies on the left, it favours *NO and #ce("Br2")*.
  (b) Reverse reaction:
  $ K_c' = 1/K_c = 1/(1.3 times 10^(-2)) = 77 $
  (c) Reverse reaction, multiplied by $1\/2$:
  $ K_c'' = (1/K_c)^(1\/2) = sqrt(77) = 8.8 $
]

#prob[Writing $K_c$ (Exercise 12, problem 2)][
  Write the expression for $K_c$. In each case indicate whether the reaction is homogeneous or heterogeneous. (a) #ce("I2(g) <=> 2 I(g)") (b) #ce("2 SO2(g) + O2(g) <=> 2 SO3(g)") (c) #ce("CO2(g) + C(s) <=> 2 CO(g)")
][
  (a) $K_c = [ce("I")]^2 \/ [ce("I2")]$, homogeneous (all gases).
  (b) $K_c = [ce("SO3")]^2 \/ ([ce("SO2")]^2 [ce("O2")])$, homogeneous.
  (c) $K_c = [ce("CO")]^2 \/ [ce("CO2")]$, heterogeneous: the solid carbon does not appear in $K$.
]

#prob[What changes $K_p$? (Exercise 12, problem 4)][
  How do the following changes affect the *value* of $K_p$ for a gas-phase endothermic reaction: (a) increase in the total pressure by adding a noble gas, (b) addition of a reactant, (c) increase in the temperature, (d) increase in the volume, (e) decrease in the temperature?
][
  Only the temperature changes $K$.
  (a) *No change.* At constant volume the noble gas does not change any partial pressure of the reacting gases: $K_p$ is unchanged, and the equilibrium does not even shift.
  (b) *No change.* $Q < K_p$, the equilibrium shifts to the right until $Q = K_p$ again, with the same $K_p$.
  (c) *$K_p$ increases.* Endothermic: heat acts like a reactant, the equilibrium shifts to the right.
  (d) *No change.* The equilibrium may shift (towards the side with more moles of gas), but $K_p$ stays the same.
  (e) *$K_p$ decreases.* The equilibrium shifts to the left.
]

#prob[Equilibrium concentrations from $K_c$ (Exercise 12, problem 6, bonus)][
  A 1.000 L flask is filled with 1.000 mol #ce("H2(g)") and 2.000 mol #ce("I2(g)") at 448 °C. $K_c = 50.5$ for #ce("H2(g) + I2(g) <=> 2 HI(g)"). What are the equilibrium concentrations?
][
  #align(center, table(columns: 4, align: center,
    [(M)], [#ce("H2")], [#ce("I2")], [HI],
    [initial], [$1.000$], [$2.000$], [$0$],
    [change], [$-x$], [$-x$], [$+2x$],
    [equilibrium], [$1.000 - x$], [$2.000 - x$], [$2x$]))
  #step[Insert in $K_c$.]
  $ 50.5 = (2x)^2/((1.000 - x)(2.000 - x)) $
  $ 4x^2 = 50.5 (2.000 - 3.000 x + x^2) $
  $ 4x^2 = 101 - 151.5 x + 50.5 x^2 $
  $ 46.5 x^2 - 151.5 x + 101 = 0 $
  #step[Quadratic formula.]
  $ x = (151.5 plus.minus sqrt(151.5^2 - 4 dot 46.5 dot 101))/(2 dot 46.5) = (151.5 plus.minus 64.5)/(93.0) $
  $ x_1 = 2.323, quad x_2 = 0.935 $
  $x_1 = 2.323$ would give $[ce("H2")] = 1.000 - 2.323 < 0$: physically impossible. So $x = 0.935$.
  #step[Equilibrium concentrations.]
  $ [ce("H2")] = 1.000 - 0.935 = 0.065 "M" $
  $ [ce("I2")] = 2.000 - 0.935 = 1.065 "M" $
  $ [ce("HI")] = 2 dot 0.935 = 1.870 "M" $
  Check: $1.870^2\/(0.065 dot 1.065) = 50.5$ ✓. (The same ratios as in problem 5, scaled by 1000.)
]

#prob[$Q$ with pressures (problem-set type)][
  For #ce("N2(g) + 3 H2(g) <=> 2 NH3(g)") at 500 °C, $K_c = 0.062$. A vessel contains $P_(ce("N2")) = 1.0$ bar, $P_(ce("H2")) = 2.0$ bar, $P_(ce("NH3")) = 0.010$ bar. In which direction does the reaction run?
][
  $Q$ from pressures must be compared with $K_p$, so convert first ($Delta n = -2$, $T = 773$ K):
  $ K_p = K_c (R T)^(Delta n) = 0.062 dot (0.08314 dot 773)^(-2) $
  $ K_p = 0.062 / 64.3^2 = 1.5 times 10^(-5) $
  $ Q_p = 0.010^2/(1.0 dot 2.0^3) = (1.0 times 10^(-4))/(8.0) = 1.25 times 10^(-5) $
  $Q_p = 1.25 times 10^(-5) < K_p = 1.5 times 10^(-5)$: the forward reaction runs, more #ce("NH3") forms. (Comparing $Q_p$ with $K_c = 0.062$ would have given the right direction only by chance.)
]

#summary[
  - Equilibrium is dynamic: $"rate"_"forward" = "rate"_"reverse"$; concentrations constant, not equal; reached from either side.
  - Law of mass action: $K_c = [C]^gamma [D]^delta \/ ([A]^alpha [B]^beta)$, exponents = coefficients; $K_p$ with partial pressures in bar. $K$ treated as dimensionless.
  - $K_p = K_c (R T)^(Delta n)$ with $R = 0.08314$ L bar/(mol K), $Delta n$ = moles of gas products − reactants.
  - $K >> 1$: products (right); $K << 1$: reactants (left). Reverse: $1\/K$; ×$n$: $K^n$; sum: $K_1 K_2$.
  - Pure solids and liquids are left out of $K$ and $Q$.
  - $Q$: same expression at any moment. $Q < K$: forward; $Q > K$: reverse; $Q = K$: equilibrium.
  - ICE table: initial, change (with one $x$ and the coefficients), equilibrium; discard roots giving negative concentrations.
  - Le Châtelier: added reactant → right; higher pressure (smaller $V$) → fewer gas moles; inert gas at constant $V$ → nothing; heating → endothermic direction. Only $T$ changes $K$.
  - $Delta G = Delta G° + R T ln Q$; at equilibrium $Delta G = 0$: $K = e^(-Delta G°\/(R T))$; $ln K = -Delta H°\/(R T) + Delta S°\/R$.
  - Catalysts change neither $K$ nor the equilibrium position, only how fast it is reached.
]
