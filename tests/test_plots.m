% Test for time_plot.m (uses compute_spectrum.m)
% Run from the "test" folder:  type  test_plots  in the Octave command window.
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'src'));

fs = 8000;                          % sampling frequency (Hz)
Tmax = 2;                           % duration (s)
t = (0:round(fs*Tmax)-1)'/fs;

% Fake "voice": two tones with slowly changing loudness
x = (0.8*sin(2*pi*200*t) + 0.4*sin(2*pi*600*t)) .* (0.5 + 0.5*sin(2*pi*0.5*t));

S = compute_spectrum(x, fs);

time_plot(S);
printf('Test 1: default scaling. Press Enter to continue.\n'); pause;

time_plot(S, [0 0.02]);
printf('Test 2: time axis 0 to 0.02 s. Press Enter to continue.\n'); pause;

time_plot(S, [], [-0.5 0.5]);
printf('Test 3: vertical scale -0.5 to 0.5. Press Enter to continue.\n'); pause;

time_plot(S, [0.5 1.0], [-1 1]);
printf('Test 4: both scales changed. Done.\n');
