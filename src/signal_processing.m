function [f, amplitude, phase, energy] = signal_processing(voice, fs)
% SIGNAL_PROCESSING  Calculates the spectrum of the recorded voice using the FFT.
%
%   [f, amplitude, phase, energy] = signal_processing(voice, fs)
%
%   Owner : Doaa (Frequency-Domain Analysis)
%   Called by : gui.m / main.m, right after the recording has finished.
%
%   INPUTS
%     voice : the recorded samples (vector). Comes from recording.m
%             (getaudiodata). Row or column both work. If it is stereo
%             (2 columns), the two channels are averaged into one.
%     fs    : sampling frequency in Hz (the value the user typed in the GUI).
%
%   OUTPUTS (all column vectors with the same length, in this exact order)
%     f         : frequency axis in Hz, from 0 up to fs/2
%     amplitude : amplitude spectrum (a sine of amplitude A gives a peak of height A)
%     phase     : phase spectrum in radians (-pi .. pi); set to 0 where the
%                 amplitude is too small for the phase to mean anything
%     energy    : energy spectral density |X(f)|^2 (energy per Hz)
%
%   The outputs go straight into frequency_plot(f, amplitude, phase, energy).

  % ---------------- 1) check the inputs ----------------
  if nargin < 2
    error('signal_processing: you must give two inputs, signal_processing(voice, fs)');
  end
  if isempty(voice) || numel(voice) < 2
    error('signal_processing: the voice signal is empty. Was anything recorded?');
  end
  if ~isscalar(fs) || fs <= 0
    error('signal_processing: fs must be one positive number (Hz)');
  end

  % ---------------- 2) prepare the signal ----------------
  voice = double(voice);           % make sure we work with normal numbers
  if ~isvector(voice)              % stereo recording: N rows x 2 columns
    voice = mean(voice, 2);        % average the channels into one (mono)
  end
  x = voice(:);                    % force a column vector
  x = x - mean(x);                 % remove the DC offset (constant part), which
                                   % would only make a useless spike at 0 Hz

  N = length(x);                   % number of samples

  % ---------------- 3) the FFT ----------------
  X = fft(x);                      % N complex numbers, one per frequency bin

  % A real signal has a mirrored spectrum, so we keep only the first half:
  % bins 0 .. floor(N/2). In Octave counting starts at 1, so that is
  % elements 1 .. K.
  K  = floor(N/2) + 1;
  Xh = X(1:K);

  % ---------------- 4) frequency axis ----------------
  % Bin k is at frequency k*fs/N Hz.
  f = (0:K-1)' * fs / N;

  % ---------------- 5) amplitude spectrum ----------------
  % Divide by N, then double every bin except DC (bin 0), because the
  % mirrored half we dropped carried the other half of the amplitude.
  amplitude = abs(Xh) / N;
  amplitude(2:end) = 2 * amplitude(2:end);
  if mod(N, 2) == 0
    % With an even N the last bin is exactly fs/2 and has no mirror,
    % so it must not be doubled.
    amplitude(end) = amplitude(end) / 2;
  end

  % ---------------- 6) phase spectrum ----------------
  phase = angle(Xh);                             % radians, -pi .. pi
  phase(amplitude < 0.01 * max(amplitude)) = 0;  % hide the phase of noise
                                                 % (bins under 1% of the peak)

  % ---------------- 7) energy spectrum ----------------
  % X/fs approximates the continuous Fourier transform X(f), so
  % |X/fs|^2 is the energy spectral density. Same doubling rule as above.
  energy = abs(Xh).^2 / fs^2;
  energy(2:end) = 2 * energy(2:end);
  if mod(N, 2) == 0
    energy(end) = energy(end) / 2;
  end
  % Check (Parseval): sum(energy) * fs/N  ==  sum(x.^2) / fs
end
