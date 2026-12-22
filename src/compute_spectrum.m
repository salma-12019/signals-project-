function S = compute_spectrum(x, fs)
% COMPUTE_SPECTRUM  Core DSP engine for the Voice Spectrum Analyzer.
%   S = compute_spectrum(x, fs)
%   x  : recorded signal (vector of samples)
%   fs : sampling frequency in Hz
%
%   Returns a struct S with fields:
%     S.t         time vector in seconds
%     S.x         signal as a column vector
%     S.f         centered frequency axis in Hz
%     S.X         centered complex spectrum (scaled by 1/N)
%     S.amplitude |X|  (a sinusoid of amplitude A shows A/2 at +/-f0)
%     S.phase     angle(X) in radians (set to 0 where amplitude is negligible)
%     S.energy    |Xraw|^2 / N   (Parseval: sum(energy) = sum(x.^2))

  x = x(:);                       % force a column vector
  N = length(x);                  % number of samples

  % 1) Time vector: t = n / fs
  n = (0:N-1)';
  t = n / fs;

  % 2) FFT, then fftshift so 0 Hz is in the middle
  Xraw = fftshift(fft(x));

  % 3) Frequency axis in Hz (works for even and odd N)
  f = (-floor(N/2) : ceil(N/2)-1)' * (fs / N);

  % 4) Amplitude, phase, energy
  X         = Xraw / N;
  amplitude = abs(X);
  phase     = angle(X);
  phase(amplitude < 1e-6 * max(amplitude)) = 0;  % avoid noisy phase on empty bins
  energy    = abs(Xraw).^2 / N;

  S = struct('t', t, 'x', x, 'f', f, 'X', X, ...
             'amplitude', amplitude, 'phase', phase, 'energy', energy);
end
