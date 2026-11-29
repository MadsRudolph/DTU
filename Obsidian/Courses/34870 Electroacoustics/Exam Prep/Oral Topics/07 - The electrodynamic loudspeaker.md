---
course: "34870"
type: exam-prep
topic: 7
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 7: The electrodynamic loudspeaker

> [!abstract] Opening line
> "The far-field pressure of a small source follows the cone's **acceleration**. Above its resonance the cone is mass-controlled, so a constant force gives constant acceleration, and the response is flat. Everything else, the T-S parameters, the impedance curve and the nonlinearities, follows from that one circuit."

## 5-minute story arc
1. **(0:45) Sketch and parts**: cone + dust cap, surround and spider (compliance, centring), voice coil in the magnet gap (Bl), basket, vent in the pole piece.
2. **(1:00) Circuit**: $e_g$, $R_E$, $L_E$ → $Bl$ → $M_{MD}$, $C_{MS}$, $R_{MS}$ → $S_D$ → front and back radiation loads. Reflected: $M_{MS} = M_{MD} + 2 S_D^2 M_{A1}$, $R_{MT} = R_{MS} + (Bl)^2/R_E$ (electrical damping dominates).
3. **(1:00) Pressure response**: $p = \frac{\rho}{2\pi r} j\omega S_D u$. Above $f_S$: $u \approx Bl\,e_g/(R_E\, j\omega M_{MS})$, so $p = \frac{\rho}{2\pi r}\frac{Bl S_D}{R_E M_{MS}} e_g$: **flat**. Below: 2nd-order high-pass. Top end: $L_E$ and beaming. Efficiency $\eta = \frac{\rho}{2\pi c R_E}(Bl S_D/M_{MS})^2$, about 0.4 % for ours.
4. **(1:00) Impedance and T-S**: $Z_E = R_E + j\omega L_E + (Bl)^2/Z_M$, peak $R_E + (Bl)^2/R_{MS}$ at $f_S$. From one curve: $r_0 = Z_{max}/R_E$, $f_1, f_2$ at $\sqrt{R_E Z_{max}}$, $Q_{MS} = f_S\sqrt{r_0}/(f_2 - f_1)$, $Q_{ES} = Q_{MS}/(r_0 - 1)$. Masses/$V_{AS}$ need a second measurement: added mass or **added box** (Lab D).
5. **(1:15) Nonlinearities**: $Bl(x)$ (coil leaves the gap, LF), $C_{MS}(x)$ (suspension hardens, below $f_S$), $L_E(x)$ and $L_E(i)$ (iron; HF modulated by LF), $R_E(T)$ (power compression), Doppler. Symmetric → odd harmonics; asymmetric → even + DC offset; two tones → IMD. Overhung coil: $X_{max} = (h_{coil} - h_{gap})/2$.

## Draw this at the board
The cross-section, the circuit, then our impedance curve with the T-S read-off.

![[F05_labD_TS_from_impedance.png]]

## Derive these
1. Flat level in the mass-controlled region (D17).
2. $Z_{max} = R_E + (Bl)^2/R_{MS}$ and the Q's from the curve (D18).
3. $V_{AS}$ from the added box: $V_{AS} = V_B[(f_C/f_S)^2 - 1]$ (D19).
4. Efficiency from $P_{ac} = R_{AR}|U|^2$ with $R_{AR} = \rho\omega^2/(2\pi c)$ (D17).

## Our own result
Scan-Speak 26W/8534G00 (System D woofer), Lab D: **$f_S$ 22.7 Hz, $Z_{max}$ 117 Ω, $R_E$ 5.7 Ω, $Q_{MS}$ 9.9, $Q_{ES}$ 0.51, $Q_{TS}$ 0.49**; closed 88 L box $f_C$ 42.0 Hz → $V_{AS} \approx 213$ L (fit 204 L, data sheet 165 L). Fitted $Bl$ 8.28 T·m, $M_{MD}$ 36.7 g, $C_{MS}$ 1.17 mm/N, $L_E$ 1.50 mH; $X_{max}$ 6 mm.

![[F06_loudspeaker_mass_control.png]]

## Traps
- Explain peak heights with $R_E + (Bl)^2/R_{MS}$: woofer 117 Ω, mid 19 Ω, tweeter 6.7 Ω (Lab D feedback, lost points).
- "Mass-controlled" refers to the **cone velocity** falling as $1/\omega$; the pressure is flat because $p \propto \omega u$.
- $Q_{ES} \ll Q_{MS}$: the amplifier's low output impedance does the damping.
- Data-sheet $M_{MS}$ includes the air load; the circuit's $M_{MD}$ does not.

## Bridges
Topic 3 (gyrator), topic 8 (box adds stiffness / a Helmholtz resonator), topic 10 (beaming once $ka > 1$, 517 Hz for our woofer), topic 4 (same chain backwards).

See also: [[Oral Question Bank#Topic 7]] · [[Board Derivations]] · [[Lecture 7 - Moving Coil Loudspeakers|L7]] · [[Lab D+E - Study Plan]] · [[Lecture 11 - Radiation, Environment, Micro-speakers & Nonlinear Models|L11 §4]]
