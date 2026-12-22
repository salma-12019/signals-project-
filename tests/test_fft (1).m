% TEST_FFT  Tests signal_processing.m and frequency_plot.m with signals whose
% spectrum we already know. No microphone is needed.
%
%   Owner : Doaa (Frequency-Domain Analysis)
%   How to run: open Octave in the project folder (or in tests/) and type
%       test_fft
%   Every check prints PASS or FAIL. At the end the frequency window opens.

clear; clc; close all;

% Make the src/ folder visible, so Octave can find signal_processing etc.
% mfilename('fullpath') = full path of this file, fileparts = its folder.
here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..', 'src'));

passed = 0;
total  = 0;
tol    = 1e-6;     % allowed numerical error
labels = {'FAIL', 'PASS'};   % labels{ok+1} gives 'PASS' when ok is true

fs = 8000;                      % sampling frequency (Hz)
t  = (0:1/fs:1-1/fs)';          % 1 second -> N = 8000 samples

% ---------------- Test 1: peaks at the right frequencies and heights ----------------
% 440 Hz with amplitude 1, plus 1000 Hz with amplitude 0.5
x = 1.0*sin(2*pi*440*t) + 0.5*sin(2*pi*1000*t);
[f, amplitude, phase, energy] = signal_processing(x, fs);

[~, i440]  = min(abs(f - 440));
[~, i1000] = min(abs(f - 1000));
[~, ibig]  = max(amplitude);
ok = abs(f(ibig) - 440) < tol && abs(amplitude(i440) - 1) < tol && abs(amplitude(i1000) - 0.5) < tol;
total = total + 1;  passed = passed + ok;
fprintf('Test 1 peaks    : biggest at %.1f Hz, A(440)=%.4f, A(1000)=%.4f  -> %s\n', ...
        f(ibig), amplitude(i440), amplitude(i1000), labels{ok+1});

% ---------------- Test 2: Parseval (energy in time = energy in frequency) ----------------
N      = length(x);
E_time = sum((x - mean(x)).^2) / fs;    % integral of |x(t)|^2 dt
E_freq = sum(energy) * fs / N;          % integral of |X(f)|^2 df
ok = abs(E_time - E_freq) < tol;
total = total + 1;  passed = passed + ok;
fprintf('Test 2 Parseval : time %.6f, frequency %.6f (expected 0.625)    -> %s\n', ...
        E_time, E_freq, labels{ok+1});

% ---------------- Test 3: phase ----------------
% cos(2*pi*500*t + pi/4) must have phase pi/4 = 0.7854 rad at 500 Hz
xp = cos(2*pi*500*t + pi/4);
[fp, ap, pp, ep] = signal_processing(xp, fs);
[~, i500] = min(abs(fp - 500));
ok = abs(pp(i500) - pi/4) < 1e-3;
total = total + 1;  passed = passed + ok;
fprintf('Test 3 phase    : phase at 500 Hz = %.4f rad (expected 0.7854)   -> %s\n', ...
        pp(i500), labels{ok+1});

% ---------------- Test 4: shape of the outputs ----------------
ok = iscolumn(f) && iscolumn(amplitude) && iscolumn(phase) && iscolumn(energy) ...
     && numel(f) == N/2 + 1 && f(1) == 0 && abs(f(end) - fs/2) < tol;
total = total + 1;  passed = passed + ok;
fprintf('Test 4 outputs  : 4 columns of length %d, f from %g to %g Hz       -> %s\n', ...
        numel(f), f(1), f(end), labels{ok+1});

% ---------------- Test 5: odd length, row vector, stereo ----------------
% Real recordings can have any length, be a row, or have 2 channels.
x_odd    = sin(2*pi*440*(0:8000)'/fs)';          % 8001 samples, row vector
x_stereo = [x, x];                               % 2 identical channels
[f5, a5] = signal_processing(x_odd, fs);
[f6, a6] = signal_processing(x_stereo, fs);
ok = numel(f5) == 4001 && f5(end) < fs/2 && max(abs(a6 - amplitude)) < tol;
total = total + 1;  passed = passed + ok;
fprintf('Test 5 inputs   : odd length, row vector and stereo all work        -> %s\n', ...
        labels{ok+1});

fprintf('\n%d of %d tests passed.\n', passed, total);

% ---------------- open the window with the test signal ----------------
frequency_plot(f, amplitude, phase, energy);

