% test_microphone.m - Standalone test for src/recording.m and microphone hardware
clear; clc; close all;

% Ensure src/ is on the path relative to this test file
this_dir = fileparts(mfilename('fullpath'));
addpath(fullfile(this_dir, '..', 'src'));

audio = recording();
fs = 16000;
n_bits = 16;
n_channels = 1;
t_max = 5;
record_time = 2;

fprintf('--- 1. Checking audio input devices ---\n');
devs = audiodevinfo(1);
assert(~isempty(devs), 'FAIL: No microphone input devices detected.');
fprintf('PASS: Found %d input device(s).\n\n', length(devs));

fprintf('--- 2. Checking input validation ---\n');
try
  audio.init_recorder(12345, n_bits, n_channels);
  error('FAIL: init_recorder accepted an invalid sample rate.');
catch err
  if strcmp(err.message, 'FAIL: init_recorder accepted an invalid sample rate.')
    rethrow(err);
  end
  fprintf('PASS: Invalid sample rate rejected.\n');
end

try
  audio.init_recorder(fs, n_bits, 3);
  error('FAIL: init_recorder accepted invalid channel count.');
catch err
  if strcmp(err.message, 'FAIL: init_recorder accepted invalid channel count.')
    rethrow(err);
  end
  fprintf('PASS: Invalid channel count rejected.\n\n');
end

fprintf('--- 3. Recording test (speak into the mic for %d s) ---\n', record_time);
rec = audio.init_recorder(fs, n_bits, n_channels);
audio.start_recording(rec, t_max);
assert(isrecording(rec), 'FAIL: Recorder did not enter recording state.');

pause(record_time);
[x, t, actual_fs] = audio.stop_and_get_audio(rec);
assert(~isrecording(rec), 'FAIL: Recorder did not stop properly.');

fprintf('--- 4. Checking captured audio data ---\n');
assert(~isempty(x) && ~isempty(t), 'FAIL: Recorded audio or time vector is empty.');
assert(size(x, 2) == 1 && size(t, 2) == 1, 'FAIL: Outputs must be mono column vectors.');
assert(length(x) == length(t), 'FAIL: x and t lengths do not match.');
assert(all(isfinite(x)), 'FAIL: Signal contains NaN or Inf values.');
assert(max(abs(x)) <= 1.0, 'FAIL: Signal exceeds normalized [-1, 1] range.');

duration = length(x) / actual_fs;
assert(duration >= record_time * 0.5 && duration <= t_max + 0.5, ...
       'FAIL: Unexpected recording duration (%.2f s).', duration);

peak = max(abs(x));
rms_val = sqrt(mean(x.^2));

fprintf('PASS: Sample rate : %d Hz\n', actual_fs);
fprintf('PASS: Samples     : %d\n', length(x));
fprintf('PASS: Duration    : %.3f s\n', duration);
fprintf('PASS: Min / Max   : %.4f / %.4f\n', min(x), max(x));
fprintf('PASS: Peak / RMS  : %.4f / %.4f\n', peak, rms_val);

if peak < 1e-4
  warning(['Signal is nearly silent. Check macOS mic permissions ' ...
           '(System Settings -> Privacy & Security -> Microphone) and input volume.']);
elseif peak >= 0.99
  warning('Signal is clipping. Lower your microphone input gain.');
end

% Quick visual sanity check
figure('Name', 'Microphone Test Waveform');
plot(t, x);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title(sprintf('Captured Audio (%d Hz, %.2f s)', actual_fs, duration));
ylim([-1, 1]);

fprintf('\nALL MICROPHONE TESTS PASSED.\n');
