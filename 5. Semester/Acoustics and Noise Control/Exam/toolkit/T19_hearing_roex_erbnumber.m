%% T19 - Hearing extras: roex filter shape, masking off-frequency, ERB number, loudness rules
% 34840 exam toolkit. Fill in the GIVEN blocks, run, read the printed lines.
%
% Solves: the roex auditory-filter parameter p from the ERB, the filter's
% attenuation at a frequency offset, the masked threshold of a tone when
% the masker sits off-frequency, the 3 dB bandwidth, the ERB number (Cam)
% of a frequency and the basilar-membrane distance between two
% frequencies, and the loudness-summation decision of Week 9 P2.
%
% Matches: Lecture 9 sec. 5.2 (block A: p = 30.2 at 1 kHz, 3 dB bandwidth =
% 0.84 ERB), Lecture 9 sec. 6 (block C: 41.6 ERBs up to 20 kHz, ~37 mm),
% Week 9 P2 (block D: 100 Hz -> the 50 Hz band is louder; 1 kHz -> equal,
% official). Block B is an own example (recomputed in Python).
% Companion: T12 (ERB, power-spectrum model, combination tones), T13
% (Greenwood, OAE, ABR, middle ear).

%% A - The rounded-exponential (roex) filter
% $$W(g) = (1+pg)\,e^{-pg},\qquad g = \frac{|f-f_c|}{f_c},\qquad \mathrm{ERB} = \frac{4f_c}{p}\ \Rightarrow\ p = \frac{4f_c}{\mathrm{ERB}}$$
fc_A = 1000;                           % GIVEN filter centre [Hz]
ERB_A = 24.7*(4.37*fc_A/1000 + 1)      % 132.6 Hz
p_A = 4*fc_A/ERB_A                     % 30.2 (larger p = sharper filter)
f_off_A = [1050 1100 1200 1500];       % GIVEN frequencies to evaluate [Hz]
g_A = abs(f_off_A - fc_A)/fc_A;
W_A = (1 + p_A*g_A).*exp(-p_A*g_A);
W_A_dB = 10*log10(W_A)                 % filter gain in dB at those frequencies
% 3 dB points where (1+x)e^-x = 0.5, x = p g = 1.678:
bw3_A = 2*1.678*fc_A/p_A               % 111 Hz = 0.84 ERB
bw3_over_ERB = bw3_A/ERB_A

%% B - Masked threshold of a tone at f_c by a narrow masker at another frequency (own example)
% Power-spectrum model: the tone is heard when its power is k times the masker power through the filter.
% $$L_s = L_{masker} + 10\log_{10}W(g) + 10\log_{10}k$$
L_masker_B = 70;  f_masker_B = 1200;   % GIVEN masker level [dB SPL], frequency [Hz] (narrowband)
k_B = 0.3;                             % GIVEN detection ratio
g_B = abs(f_masker_B - fc_A)/fc_A;
Ls_B = L_masker_B + 10*log10((1 + p_A*g_B)*exp(-p_A*g_B)) + 10*log10(k_B)   % 47.0 dB
% Symmetric roex = symmetric masking. Real filters get broader on the LOW
% side at high level, so a masker BELOW the tone masks more (upward spread).

%% C - ERB number (Cam): how many filters, how far on the basilar membrane
% $$E(F) = 21.4\log_{10}(4.37F+1)\ \text{ERBs},\ F\ \text{in kHz};\qquad \Delta x\approx0.89\ \text{mm per ERB}$$
F_C = [1 20];                          % GIVEN [kHz]
E_C = 21.4*log10(4.37*F_C + 1)         % 15.6 and 41.6 ERBs
x_C_mm = 0.89*E_C                      % 13.9 mm and 37.1 mm (BM ~ 35 mm long)
fa_C = 0.85;  fb_C = 0.90;             % GIVEN two tones [kHz] (2022 MC14)
dE_C = 21.4*log10(4.37*fb_C + 1) - 21.4*log10(4.37*fa_C + 1)   % 0.42 ERB apart -> same filter, beats

%% D - Loudness of two noise bands with equal power (Week 9 P2)
% Inside one filter only the total power counts. Spread over SEVERAL filters
% the same power sounds louder (loudness summation).
fc_D = [100 1000];                     % GIVEN centre frequencies [Hz]
bw_D = [20 50];                        % GIVEN the two noise bandwidths [Hz]
ERB_D = 24.7*(4.37*fc_D/1000 + 1)      % 35.5 Hz and 132.6 Hz
wider_than_ERB_100Hz = bw_D > ERB_D(1) % [0 1]: at 100 Hz the 50 Hz band spills over -> it is LOUDER
wider_than_ERB_1kHz = bw_D > ERB_D(2)  % [0 0]: at 1 kHz both fit -> EQUALLY loud
fiftyHz_louder_at_100Hz = wider_than_ERB_100Hz(2) && ~wider_than_ERB_100Hz(1)
equal_at_1kHz = ~any(wider_than_ERB_1kHz)

%% E - Loudness level and loudness
% $$N = 2^{(L_N-40)/10}\ \text{sone},\qquad L_N = 40 + 10\log_2 N\ \text{phon}$$
LN_E = [40 50 60 70];
N_E = 2.^((LN_E - 40)/10)              % 1 2 4 8 sone
N_target_E = 3;                        % GIVEN loudness [sone]
LN_target_E = 40 + 10*log2(N_target_E) % 55.8 phon
% Facts: phon = dB SPL at 1 kHz. Forward masking ~200 ms, backward ~20 ms.
% Loudness builds up over ~100 ms (short bangs sound weaker). An A-weighted
% SLM does not measure loudness (no masking, no summation; ISO 532 does).
