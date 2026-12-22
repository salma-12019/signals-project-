function S = compute_spectrum(x, fs)
% Task 2: DSP and frequency math engine
% Input : x  = recorded samples, fs = sampling frequency (Hz)
% Output: S  = one package (struct) holding everything the graphs need

x = x(:);                 % make x a column vector
N = length(x);            % number of samples (Lab 1: length)

% 1) time vector: sample n happens at t = n/fs
n = (0:N-1)';
t = n/fs;

% 2) Fourier transform (Lab 9: fft and fftshift)
Xraw = fftshift(fft(x));  % fftshift puts f = 0 in the middle

% 3) frequency axis in Hz: bin spacing is fs/N
f = (-floor(N/2):ceil(N/2)-1)' * (fs/N);

% 4) amplitude, phase, energy (Lab 2: abs and angle)
X = Xraw/N;                       % scaled so a sine of amplitude A shows A/2
amplitude = abs(X);
phase     = angle(X);
phase(amplitude < 1e-6*max(amplitude)) = 0;   % ignore phase of empty bins
energy    = abs(Xraw).^2 / N;

S.t = t;  S.x = x;  S.f = f;  S.X = X;
S.amplitude = amplitude;  S.phase = phase;  S.energy = energy;
end
