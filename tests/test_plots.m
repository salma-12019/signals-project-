% Test for time_plot.m  (uses compute_spectrum.m from Task 2)
% Make sure compute_spectrum.m and time_plot.m are in the same folder.

fs = 8000;                          % sampling frequency (Hz)
Tmax = 2;                           % duration (s)
t = (0:round(fs*Tmax)-1)'/fs;

% Fake "voice": two tones with a slowly changing loudness
x = (0.8*sin(2*pi*200*t) + 0.4*sin(2*pi*600*t)) .* (0.5 + 0.5*sin(2*pi*0.5*t));

S = compute_spectrum(x, fs);

% 1) Default scaling: whole signal
time_plot(S);
printf('Test 1: default scaling - press Enter to continue\n'); pause;

% 2) Zoom the time axis to the first 20 ms (the 200 Hz wave becomes visible)
time_plot(S, [0 0.02]);
printf('Test 2: time axis 0 to 0.02 s - press Enter to continue\n'); pause;

% 3) Change only the vertical scale
time_plot(S, [], [-0.5 0.5]);
printf('Test 3: vertical scale -0.5 to 0.5 - press Enter to continue\n'); pause;

% 4) Change both
time_plot(S, [0.5 1.0], [-1 1]);
printf('Test 4: both scales changed. Done.\n');

