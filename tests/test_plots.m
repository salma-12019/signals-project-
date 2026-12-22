% Test of time_plot (uses compute_spectrum)
% Run from the "test" folder: type  test_plots  in the Command Window
clear; clc; close all;
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'src'));

fs = 8000;                          % sampling frequency (Hz)
Tmax = 2;                           % duration (s)
t = 0:1/fs:Tmax-1/fs;
% fake voice: two tones whose loudness changes slowly
x = (0.8*sin(2*pi*200*t) + 0.4*sin(2*pi*600*t)) .* (0.5 + 0.5*sin(2*pi*0.5*t));

S = compute_spectrum(x, fs);

time_plot(S)                        % 1) automatic scales
disp('Test 1: automatic scales. Press Enter.'), pause

time_plot(S, [0 0.02])              % 2) zoom time axis to 20 ms
disp('Test 2: time axis 0 to 0.02 s. Press Enter.'), pause

time_plot(S, [], [-0.5 0.5])        % 3) change only the vertical axis
disp('Test 3: vertical axis -0.5 to 0.5. Press Enter.'), pause

time_plot(S, [0.5 1], [-1 1])       % 4) change both
disp('Test 4: both axes changed. Done.')
