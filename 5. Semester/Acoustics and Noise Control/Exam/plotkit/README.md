# 34840 plot functions (`ac_…`)

One call draws one figure and prints the key numbers; `r = ac_…(…)` also returns them in a struct.
`Save="name"` writes `plots/name.png` (for the hand-in). `ac_help` lists them. On the MATLAB path from
`~/Documents/MATLAB/startup.m` (both PCs).

| function | draws | prints |
|---|---|---|
| `ac_standing(pi_, R, f, d=0.6)` | \|p\| and L_p against the distance from a reflecting surface (R may be complex) | p_max, p_min, L_max, L_min, s, α, first minimum, \|p\| at d |
| `ac_twosource(L1, L2, dr, f=500)` | total level of two coherent sources against frequency (`Phase=180` for antiphase) | max, min, incoherent sum, first cancellation |
| `ac_floor(h, f=200, d=0.2)` | power of a monopole over a hard floor (+3 dB) and of an antiphase pair | both at f |
| `ac_transmissibility(f0, zeta=0.05, f=50)` | force transmissibility in dB | T and the isolation at f, T at resonance |
| `ac_masslaw(m, fc=1200, eta=0.01, f=500)` | mass law (normal, field) and the region above f_c | R₀, R_field, R above f_c at f |
| `ac_directivity(ka)` | baffled piston polar pattern | −3 dB angle, first null |

`c` defaults to 343 m/s (`c=344` to change it); levels use the amplitude/√2 as rms.
Gate: `matlab -batch test_plotkit` (21 of 21, 6-Dec-2026). The 2022–2024 papers never ask for a plot:
these are checks on the numbers and figures for a written answer.
