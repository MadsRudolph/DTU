function run_all_checks
%RUN_ALL_CHECKS  Run every T*.m template and compare its pre-filled answers
% with reference answers (Rashid's printed answers, the sample-exam numbers
% worked in the topic notes, or own examples recomputed independently in
% Python, labelled "own:"). Run this the evening before the exam, and once
% with Wi-Fi OFF on the exam laptop, to prove MATLAB and every template work.
%
%   cd toolkit;  run_all_checks          (headless: matlab -batch run_all_checks)
%
% Each row: script, variable, element, reference answer, tolerance, label.
% A template that crashes is reported as FAIL with its error message.

set(groot, 'defaultFigureVisible', 'off');
checks = {
 'T01_waveforms_rms_avg',    'Iav_sine',      1, 31.83,     0.01,    '2023 Q1c reading A avg [A]'
 'T01_waveforms_rms_avg',    'Irms_sine',     1, 50.0,      0.01,    '2023 Q1c reading A rms [A]'
 'T01_waveforms_rms_avg',    'Iav_fw',        1, 63.66,     0.01,    '2023 Q1c reading B avg [A]'
 'T01_waveforms_rms_avg',    'Irms_fw',       1, 70.71,     0.01,    '2023 Q1c reading B rms [A]'
 'T01_waveforms_rms_avg',    'Irms_int',      1, 50.0,      0.001,   'integral rms = closed form [A]'
 'T01_waveforms_rms_avg',    'Irms_ped',      1, 14.72,     0.01,    'own: ramp 10->30 A, D 0.5 rms [A]'
 'T02_diode_and_recovery',   'I_10',          1, 235.4,     0.1,     '2022 Q1d I(1.0 V) [A]'
 'T02_diode_and_recovery',   'I_08',          1, 0.0790,    0.0002,  '2022 Q1d I(0.8 V) [A]'
 'T02_diode_and_recovery',   'Von',           1, 0.80,      0.002,   '2022 Q1d Von secant [V]'
 'T02_diode_and_recovery',   'Ron',           1, 0.85e-3,   0.01e-3, '2022 Q1d Ron secant [Ohm]'
 'T02_diode_and_recovery',   'IRR',           1, 320,       0.01,    '2023 Q1d IRR (SF = tb/ta) [A]'
 'T02_diode_and_recovery',   'QRR',           1, 960e-6,    1e-9,    '2023 Q1d QRR [C]'
 'T02_diode_and_recovery',   'QRR2',          1, 135e-6,    1e-9,    'Rashid ex 2.2 QRR [C]'
 'T02_diode_and_recovery',   'IRR2',          1, 90,        0.01,    'Rashid ex 2.2 IRR [A]'
 'T02_diode_and_recovery',   'Is_from_point', 1, 2.17e-8,   0.01e-8, 'Rashid ex 2.1 IS [A]'
 'T02_diode_and_recovery',   'VD1',           1, 2750,      0.1,     'A2.1(a) VD1 [V]'
 'T02_diode_and_recovery',   'R2',            1, 125e3,     1,       'A2.1(b) R2 [Ohm]'
 'T02_diode_and_recovery',   'W_R',           1, 2.42e-3,   0.001e-3,'A2.2 energy in R [J]'
 'T02_diode_and_recovery',   'vc_t',          1, 139.6,     0.1,     'A2.2 vc(2 us) [V]'
 'T02_diode_and_recovery',   'W_L',           1, 7.5625,    0.001,   'A2.3 stored energy [J]'
 'T02_diode_and_recovery',   'Ip_lc',         1, 110,       0.01,    'A2.4 peak current [A]'
 'T02_diode_and_recovery',   't1_lc',         1, 125.66e-6, 0.01e-6, 'A2.4 conduction time [s]'
 'T02_diode_and_recovery',   'tc',            1, 34.28e-6,  0.01e-6, 'A2.5 conduction time [s]'
 'T02_diode_and_recovery',   'i_pk',          1, 0.663,     0.001,   'A2.5 peak current [A]'
 'T03_rectifier_1ph',        'Vdc',           1, 146.42,    0.01,    '2023 Q2a Vdc [V]'
 'T03_rectifier_1ph',        'eta',           1, 0.8106,    0.0001,  '2023 Q2a efficiency'
 'T03_rectifier_1ph',        'FF',            1, 1.1107,    0.0001,  '2023 Q2a FF'
 'T03_rectifier_1ph',        'RF',            1, 0.4834,    0.0001,  '2023 Q2a RF'
 'T03_rectifier_1ph',        'TUF',           1, 0.8106,    0.0001,  '2023 Q2a TUF (bridge)'
 'T03_rectifier_1ph',        'TUF_ct',        1, 0.5732,    0.0001,  'Problem 3.1 TUF centre-tap'
 'T03_rectifier_1ph',        'CF',            1, 1.4142,    0.0001,  '2023 Q2a CF'
 'T03_rectifier_1ph',        'PF',            1, 1.0,       1e-9,    '2023 Q2a PF'
 'T03_rectifier_1ph',        'I0',            1, 62.53,     0.01,    '2022 Q2c I0 [A]'
 'T03_rectifier_1ph',        'PIV_B',         1, 325.3,     0.1,     '2022 Q2d PIV [V]'
 'T03_rectifier_1ph',        'beta_c',        1, 175,       0.5,     'Rev slide 13 table: x 0.5, th 30 -> beta [deg]'
 'T03_rectifier_1ph',        'HF_D',          1, 0.4834,    0.0001,  'A3.2 HF (highly inductive)'
 'T03_rectifier_1ph',        'PF_D',          1, 0.9003,    0.0001,  'A3.2 PF'
 'T04_rectifier_3ph',        'Vm',            1, 169.7,     0.05,    'Problem 3.4 Vm [V]'
 'T04_rectifier_3ph',        'TUF',           1, 0.9542,    0.0002,  'Problem 3.4 TUF'
 'T04_rectifier_3ph',        'PIV',           1, 293.9,     0.1,     'Problem 3.4 PIV [V]'
 'T04_rectifier_3ph',        'Im',            1, 62.83,     0.01,    'Problem 3.4 peak diode current [A]'
 'T04_rectifier_3ph',        'eta_q',         1, 0.9677,    0.0001,  'Problem 3.3 efficiency (q = 3)'
 'T04_rectifier_3ph',        'FF_q',          1, 1.0166,    0.0001,  'Problem 3.3 FF'
 'T04_rectifier_3ph',        'TUF_q',         1, 0.6642,    0.0002,  'Problem 3.3 TUF'
 'T04_rectifier_3ph',        'I0',            1, 105.19,    0.01,    'A3.3 50 Hz I0 at pi/3 [A]'
 'T04_rectifier_3ph',        'ID_av_C',       1, 36.12,     0.01,    'A3.3 diode average [A]'
 'T04_rectifier_3ph',        'Io_rms',        1, 108.40,    0.01,    'A3.3 output rms [A]'
 'T04_rectifier_3ph',        'PF_C',          1, 0.9553,    0.0001,  'A3.3 PF'
 'T05_rectifier_filters',    'L_filter',      1, 7.46,      0.005,   'Problem 2.6 L [H]'
 'T05_rectifier_filters',    'C',             1, 151.4e-6,  0.1e-6,  'Problem 2.7 C [F]'
 'T05_rectifier_filters',    'Vdc_C',         1, 290.6,     0.05,    'Problem 2.7 Vdc [V]'
 'T05_rectifier_filters',    'Ce',            1, 393e-6,    0.5e-6,  'A3.4 Ce [F] (group report)'
 'T05_rectifier_filters',    'Le',            1, 36.8e-3,   0.05e-3, 'A3.4 Le [H] (group report)'
 'T05_rectifier_filters',    'L_cr',          1, 35.3e-3,   0.05e-3, 'A3.4 slide critical L [H]'
 'T05_rectifier_filters',    'Vx',            1, 9.0,       0.001,   'Problem 2.9 Vx [V]'
 'T05_rectifier_filters',    'mu',            1, 20.6,      0.05,    'Problem 2.9 overlap [deg]'
 'T05_rectifier_filters',    'Vrr_percent',   1, 9.55,      0.01,    'Problem 2.10 loss at 2 kHz [%]'
 'T06_chopper',              'Va_A',          1, 109,       0.001,   'A3.1 Va [V]'
 'T06_chopper',              'Vo_A',          1, 154.1,     0.05,    'A3.1 Vo [V]'
 'T06_chopper',              'eta_A',         1, 0.9909,    0.0001,  'A3.1 efficiency'
 'T06_chopper',              'Ri_A',          1, 20.18,     0.01,    'A3.1 Ri [Ohm]'
 'T06_chopper',              'V1_A',          1, 98.1,      0.05,    'A3.1 fundamental [V]'
 'T06_chopper',              'I1',            1, 15.577,    0.001,   '2023 Q3b I1 [A]'
 'T06_chopper',              'I2',            1, 15.623,    0.001,   '2023 Q3b I2 [A]'
 'T06_chopper',              'dI',            1, 0.0469,    0.0001,  '2023 Q3b ripple at k 0.8 [A]'
 'T06_chopper',              'dImax',         1, 0.0733,    0.0001,  '2023 Q3b max ripple (k 0.5) [A]'
 'T06_chopper',              'Ri',            1, 17.63,     0.01,    '2023 Q3b Ri = Vs/Is [Ohm]'
 'T06_chopper',              'xc',            1, 0.799,     0.001,   '2023 Q3b continuity limit'
 'T06_chopper',              'L_crit_1',      1, 16.7e-6,   0.05e-6, '2023 Q3b L where I1 = 0 [H]'
 'T06_chopper',              'I1',            2, 18.37,     0.01,    'A3.2 I1 [A]'
 'T06_chopper',              'I2',            2, 25.63,     0.01,    'A3.2 I2 [A]'
 'T06_chopper',              'Io',            2, 22.10,     0.01,    'A3.2 Io rms [A]'
 'T06_chopper',              'Ri',            2, 19.82,     0.01,    'A3.2 Ri [Ohm]'
 'T06_chopper',              'IR',            2, 15.77,     0.01,    'A3.2 IR [A]'
 'T06_chopper',              'I1',            3, 11.213,    0.001,   '2022 Q3b I1 [A]'
 'T06_chopper',              'I2',            3, 11.787,    0.001,   '2022 Q3c I2 [A]'
 'T06_chopper',              'dI',            3, 0.575,     0.001,   '2022 Q3d ripple [A]'
 'T06_chopper',              'Ri',            3, 39.99,     0.01,    '2022 Q3f Ri [Ohm]'
 'T06_chopper',              'Lc_linear',     3, 250e-6,    1e-9,    '2022 Q3g linear-ripple L [H]'
 'T06_chopper',              'L_D',           1, 27.5e-3,   0.01e-3, 'A3.3 L [H]'
 'T06_chopper',              'I1_E',          1, 3.64,      0.005,   'A3.4 I1 [A]'
 'T06_chopper',              'I2_E',          1, 4.41,      0.005,   'A3.4 I2 [A]'
 'T06_chopper',              'dI_E',          1, 0.769,     0.001,   'A3.4 ripple [A]'
 'T07_buck_boost_buckboost', 'k',             1, 0.4167,    0.0001,  'A3.5 k'
 'T07_buck_boost_buckboost', 'L',             1, 145.8e-6,  0.1e-6,  'A3.5 L [H]'
 'T07_buck_boost_buckboost', 'C',             1, 200e-6,    0.1e-6,  'A3.5 C [F]'
 'T07_buck_boost_buckboost', 'Lc',            1, 5.83e-3,   0.01e-3, 'A3.5 Lc [H]'
 'T07_buck_boost_buckboost', 'Cc',            1, 0.40e-6,   0.005e-6,'A3.5 Cc [F]'
 'T07_buck_boost_buckboost', 'dI_b',          1, 0.889,     0.001,   'A3.6 ripple [A]'
 'T07_buck_boost_buckboost', 'I2_b',          1, 1.944,     0.001,   'A3.6 peak [A]'
 'T07_buck_boost_buckboost', 'dVc_b',         1, 60.6e-3,   0.1e-3,  'A3.6 dVc [V]'
 'T07_buck_boost_buckboost', 'Lc_b',          1, 44.4e-6,   0.1e-6,  'A3.6 Lc corrected [H]'
 'T07_buck_boost_buckboost', 'Lc_b_slide',    1, 133.3e-6,  0.1e-6,  'A3.6 Lc slide form (book) [H]'
 'T07_buck_boost_buckboost', 'Cc_b',          1, 0.444e-6,  0.001e-6,'A3.6 Cc [F]'
 'T07_buck_boost_buckboost', 'Va_c',          1, -4,        1e-9,    'A3.7 Va [V]'
 'T07_buck_boost_buckboost', 'dVc_c',         1, 56.8e-3,   0.1e-3,  'A3.7 dVc [V]'
 'T07_buck_boost_buckboost', 'Ip_c',          1, 2.067,     0.001,   'A3.7 Ip [A]'
 'T07_buck_boost_buckboost', 'Lc_c',          1, 36e-6,     0.01e-6, 'A3.7 Lc corrected [H]'
 'T07_buck_boost_buckboost', 'Lc_c_slide',    1, 48e-6,     0.01e-6, 'A3.7 Lc slide form (book) [H]'
 'T07_buck_boost_buckboost', 'Cc_c',          1, 1.5625e-6, 0.001e-6,'A3.7 Cc [F]'
 'T07_buck_boost_buckboost', 'M_buck',        1, 0.5798,    0.0001,  'own: buck DCM gain (charge balance)'
 'T07_buck_boost_buckboost', 'M_bb',          1, 0.8944,    0.0001,  'own: buck-boost DCM gain'
 'T08_inverter_1ph',         'Io1',           1, 20.70,     0.01,    '2023 Q4c Io1 [A]'
 'T08_inverter_1ph',         'THD_i',         1, 0.0837,    0.0001,  '2023 Q4c THD of current'
 'T08_inverter_1ph',         'P0',            1, 4316,      1,       '2023 Q4c P0 [W]'
 'T08_inverter_1ph',         'P01',           1, 4286,      1,       '2023 Q4c P01 [W]'
 'T08_inverter_1ph',         'Is',            1, 18.77,     0.01,    '2023 Q4c Is [A]'
 'T08_inverter_1ph',         'IQ_rms',        1, 14.69,     0.01,    '2023 Q4c IQ rms [A]'
 'T08_inverter_1ph',         'Ip_sum9',       1, 32.94,     0.01,    '2023 Q4c peak, sum to n = 9 [A]'
 'T08_inverter_1ph',         'Ip_true',       1, 29.27,     0.01,    '2023 Q4c true peak [A]'
 'T08_inverter_1ph',         'THD_v',         1, 0.4834,    0.0001,  'A6.1 THD square wave'
 'T08_inverter_1ph',         'DF_v',          1, 0.0380,    0.0001,  'A6.1 DF square wave'
 'T08_inverter_1ph',         'Vo1R',          1, 21.61,     0.01,    'A6.1 half bridge Vo1 [V]'
 'T08_inverter_1ph',         'PoR',           1, 240,       0.01,    'A6.1 Po [W]'
 'T08_inverter_1ph',         'IsR',           1, 5,         0.001,   'A6.1 Is [A]'
 'T08_inverter_1ph',         'Vo1R',          3, 43.22,     0.01,    '2022 Q4c full bridge Vo1 [V]'
 'T08_inverter_1ph',         'PoR',           3, 460.8,     0.01,    '2022 Q4c Po [W]'
 'T08_inverter_1ph',         'IQavgR',        3, 4.8,       0.001,   '2022 Q4c IQ average [A]'
 'T08_inverter_1ph',         'IsR',           3, 9.6,       0.001,   '2022 Q4c Is [A]'
 'T09_inverter_3ph_pwm',     'VL',            1, 179.63,    0.01,    'A6.4 VL [V]'
 'T09_inverter_3ph_pwm',     'VL1',           1, 171.53,    0.01,    'A6.4 VL1 [V]'
 'T09_inverter_3ph_pwm',     'Vp1',           1, 99.03,     0.01,    'A6.4 Vp1 [V]'
 'T09_inverter_3ph_pwm',     'THD_L',         1, 0.3108,    0.0001,  'A6.4 THD'
 'T09_inverter_3ph_pwm',     'IL',            1, 11.29,     0.01,    'A6.4 50 Hz IL [A]'
 'T09_inverter_3ph_pwm',     'Po',            1, 1911.4,    0.5,     'A6.4 50 Hz Po [W]'
 'T09_inverter_3ph_pwm',     'IQ_rms',        1, 7.98,      0.01,    'A6.4 50 Hz IQ rms [A]'
 'T09_inverter_3ph_pwm',     'delta_deg',     1, 21.6,      1e-9,    'A6.6 pulse width [deg]'
 'T09_inverter_3ph_pwm',     'Vo_mp',         1, 77.46,     0.01,    'A6.6 Vo [V]'
 'T09_inverter_3ph_pwm',     'T1',            1, 55.67e-6,  0.01e-6, 'own: SVPWM T1 [s]'
 'T09_inverter_3ph_pwm',     'T2',            1, 29.62e-6,  0.01e-6, 'own: SVPWM T2 [s]'
 'T09_inverter_3ph_pwm',     'gain_sv',       1, 1.1547,    0.0001,  'SVPWM vs SPWM gain'
 'T09_inverter_3ph_pwm',     'alphas',        1, 23.62,     0.05,    'A6.5 alpha1 [deg] (book 23.62)'
 'T09_inverter_3ph_pwm',     'alphas',        2, 33.30,     0.05,    'A6.5 alpha2 [deg] (book 33.3)'
 'T09_inverter_3ph_pwm',     'Ce',            1, 68.9e-6,   0.1e-6,  'own: A6.5 output C (Xc7 = Z7/10) [F]'
 'T10_multilevel',           'N_clamp_diodes',1, 12,        0,       '5-level diode-clamped diodes'
 'T10_multilevel',           'N_switches',    1, 8,         0,       '5-level switches per leg'
 'T10_multilevel',           'levels_line',   1, 9,         0,       '5-level -> 9-level line voltage'
 'T10_multilevel',           'm_c',           1, 7,         0,       '3 H-bridges -> 7 levels'
 'T10_multilevel',           'alpha_d',       1, 6.57,      0.01,    'A6.7 alpha1 [deg]'
 'T10_multilevel',           'alpha_d',       2, 18.94,     0.01,    'A6.7 alpha2 [deg]'
 'T10_multilevel',           'alpha_d',       3, 27.18,     0.01,    'A6.7 alpha3 [deg]'
 'T10_multilevel',           'alpha_d',       4, 45.14,     0.01,    'A6.7 alpha4 [deg]'
 'T10_multilevel',           'alpha_d',       5, 62.24,     0.01,    'A6.7 alpha5 [deg]'
 'T10_multilevel',           'B1_d',          1, 5.093,     0.001,   'A6.7 B1 [Vdc]'
 'T10_multilevel',           'THD_d',         1, 0.0793,    0.0002,  'A6.7 THD'
 'T11_thyristor_controlled', 'Vdc',           1, 54.02,     0.01,    'A7.1b Vdc [V]'
 'T11_thyristor_controlled', 'Vn',            1, 0.5,       1e-9,    'A7.1b Vn'
 'T11_thyristor_controlled', 'HF',            1, 0.4834,    0.0001,  'A7.1b HF'
 'T11_thyristor_controlled', 'PF',            1, 0.4502,    0.0001,  'A7.1b PF'
 'T11_thyristor_controlled', 'Vdc2',          1, 70.03,     0.01,    '2022 Q6c Vdc [V]'
 'T11_thyristor_controlled', 'PF2',           1, 0.6366,    0.0001,  '2022 Q6c PF'
 'T11_thyristor_controlled', 'VdcR',          1, 184.80,    0.01,    '2022 Q5f Vdc (30 deg) [V]'
 'T11_thyristor_controlled', 'VrmsR',         1, 216.81,    0.01,    '2022 Q5f Vrms [V]'
 'T11_thyristor_controlled', 'VdcR',          2, 169.06,    0.01,    '2023 Q3d Vdc (45 deg) [V]'
 'T11_thyristor_controlled', 'VrmsR',         2, 209.77,    0.01,    '2023 Q3d Vrms [V]'
 'T11_thyristor_controlled', 'ILo',           1, 49.34,     0.01,    'A7.2 60 Hz ILo (Rashid) [A]'
 'T11_thyristor_controlled', 'IA',            1, 44.02,     0.01,    'A7.2 60 Hz IA (Rashid) [A]'
 'T11_thyristor_controlled', 'IR',            1, 63.70,     0.01,    'A7.2 60 Hz IR (Rashid) [A]'
 'T11_thyristor_controlled', 'alpha_c60',     1, 73.23,     0.01,    'A7.2 60 Hz alpha_c (Rashid) [deg]'
 'T11_thyristor_controlled', 'ILo',           2, 41.57,     0.01,    'A7.2 50 Hz ILo [A]'
 'T11_thyristor_controlled', 'Irms_F',        2, 90.96,     0.01,    'A7.2 50 Hz Irms [A]'
 'T11_thyristor_controlled', 'alpha_c50',     1, 71.03,     0.01,    'A7.2 50 Hz alpha_c [deg]'
 'T11_thyristor_controlled', 'HF3',           1, 0.3108,    0.0001,  '3-ph full converter HF'
 'T11_thyristor_controlled', 'Vdc3',          1, 243.27,    0.01,    'own: 3-ph 208 V, 30 deg Vdc [V]'
 'T11_thyristor_controlled', 'mu_1ph',        1, 4.004,     0.001,   'own: overlap 1-ph [deg]'
 'T12_losses_heatsink',      'Pon',           1, 15,        1e-9,    'own: conduction loss [W]'
 'T12_losses_heatsink',      'Psw_R',         1, 20,        1e-9,    'own: switching loss resistive [W]'
 'T12_losses_heatsink',      'Psw_L',         1, 60,        1e-9,    'own: switching loss inductive [W]'
 'T12_losses_heatsink',      'RSA_max',       1, 1.5,       1e-9,    'own: heat sink RSA [C/W]'
 'T12_losses_heatsink',      'TJ_75W',        1, 205,       1e-9,    'own: TJ with 75 W [C]'
 'T12_losses_heatsink',      'Cs',            1, 1.364e-6,  0.001e-6,'own: snubber Cs [F]'
 'T12_losses_heatsink',      'Rs_damp',       1, 2.54,      0.01,    'own: snubber Rs damping [Ohm]'
 'T12_losses_heatsink',      'Ps',            1, 330,       0.5,     'own: snubber loss [W]'
 'T13_waveform_plots',       'Vdc_A_plot',    1, 146.42,    0.01,    'plot: 2023 Q2 bridge Vdc [V]'
 'T13_waveform_plots',       'Idc_B_plot',    1, 78.83,     0.01,    'plot: 2022 Q2 RLE Idc = T03 [A]'
 'T13_waveform_plots',       'Ia_D_plot',     1, 15.60,     0.01,    'plot: 2023 Q3b chopper Ia [A]'
 'T13_waveform_plots',       'Is_D_plot',     1, 12.48,     0.01,    'plot: 2023 Q3b chopper Is = T06 [A]'
 'T13_waveform_plots',       'Io_E_plot',     1, 20.78,     0.01,    'plot: 2023 Q4c inverter Io [A]'
 'T13_waveform_plots',       'Io1_E_plot',    1, 20.70,     0.01,    'plot: 2023 Q4c inverter Io1 [A]'
 'T13_waveform_plots',       'V1_F_plot',     1, 80.0,      0.2,     'plot: SPWM fundamental = ma*Vs [V]'
 'T13_waveform_plots',       'V1_G_plot',     1, 306.19,    0.05,    'plot: staircase V1 = T10 [V]'
 'T13_waveform_plots',       'VdcR_H_plot',   1, 169.06,    0.02,    'plot: 2023 Q3d Vdc (45 deg) [V]'
 'T13_waveform_plots',       'VrmsR_H_plot',  1, 209.77,    0.02,    'plot: 2023 Q3d Vrms [V]'
 'T13_waveform_plots',       'VdcL_H_plot',   1, 140.06,    0.02,    'plot: full converter, Ia const [V]'
 'T13_waveform_plots',       'QRR_I_plot',    1, 960e-6,    1e-9,    'plot: 2023 Q1d QRR [C]'
 'T14_ac_voltage_controller','Vo_A',          1, 115,       1e-9,    'own: on-off k = 0.25 Vo [V]'
 'T14_ac_voltage_controller','Vo',            1, 84.85,     0.01,    'A7.9 Vo [V]'
 'T14_ac_voltage_controller','PF',            1, 0.7071,    0.0001,  'A7.9 PF'
 'T14_ac_voltage_controller','IA',            1, 2.70,      0.01,    'A7.9 IA [A]'
 'T14_ac_voltage_controller','IR',            1, 6.00,      0.01,    'A7.9 IR [A]'
 'T14_ac_voltage_controller','beta_C',        1, 222.49,    0.01,    'own: RL beta [deg]'
 'T14_ac_voltage_controller','Vo_C',          1, 216.01,    0.01,    'own: RL Vo [V]'
 'T14_ac_voltage_controller','Io_C',          1, 14.91,     0.01,    'own: RL Io [A]'
 'T14_ac_voltage_controller','PF_C',          1, 0.6484,    0.0001,  'own: RL PF'
 'T14_ac_voltage_controller','ratio_D',       3, 0.8407,    0.0001,  'own: 3-ph star Vo/Vs at 60 deg'
 'T14_ac_voltage_controller','ratio_D',       4, 0.5415,    0.0001,  'own: 3-ph star Vo/Vs at 90 deg'
};

scripts = unique(checks(:,1), 'stable');
ws = struct();
errs = struct();
for i = 1:numel(scripts)
    [ws.(scripts{i}), errs.(scripts{i})] = run_one(scripts{i});
end

fprintf('\n%-5s %-4s %-46s %14s %14s\n', 'RES', 'T', 'check', 'got', 'reference');
n_pass = 0;
for i = 1:size(checks, 1)
    [scr, var, idx, expected, tol, label] = checks{i, :};
    tag = scr(1:3);
    if ~isempty(errs.(scr))
        fprintf('FAIL  %-4s %-46s  script error: %s\n', tag, label, errs.(scr));
        continue
    end
    if ~isfield(ws.(scr), var)
        fprintf('FAIL  %-4s %-46s  variable %s missing\n', tag, label, var);
        continue
    end
    v = ws.(scr).(var);
    got = v(idx);
    ok = abs(double(got) - expected) <= tol;
    if ok
        res = 'PASS';
        n_pass = n_pass + 1;
    else
        res = 'FAIL';
    end
    fprintf('%-5s %-4s %-46s %14s %14s\n', res, tag, label, num2str(got, 5), num2str(expected, 5));
end
fprintf('\n%d of %d checks passed, %d templates run.\n', n_pass, size(checks, 1), numel(scripts));
if n_pass < size(checks, 1)
    error('run_all_checks:failed', '%d check(s) failed.', size(checks, 1) - n_pass);
end
end

function [vars__, err__] = run_one(script__)
% Run one template in this function's own workspace, silently, and return
% every variable it created.
err__ = '';
vars__ = struct();
try
    evalc(script__);
catch ME__
    err__ = ME__.message;
    return
end
names__ = who;
for n__ = 1:numel(names__)
    if ~endsWith(names__{n__}, '__')
        vars__.(names__{n__}) = eval(names__{n__});
    end
end
end
