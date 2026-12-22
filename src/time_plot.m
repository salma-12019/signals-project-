function time_plot(S, tlim, ylim_)
% Plots the voice signal against time and lets the user change both scales.
%   time_plot(S)                           automatic scales
%   time_plot(S, [tmin tmax])              change the time axis
%   time_plot(S, [tmin tmax], [ymin ymax]) change time and vertical axes
%   time_plot(S, [], [ymin ymax])          change only the vertical axis
% S is the package returned by compute_spectrum(x, fs).

if nargin < 2, tlim = []; end     % no limits given -> automatic
if nargin < 3, ylim_ = []; end

figure(1)
plot(S.t, S.x)
xlabel('t (s)'), ylabel('x(t)'), title('Voice signal in time domain'), grid on

% time-axis scale
if isempty(tlim)
  xlim([S.t(1) S.t(end)])         % show the whole recording
else
  xlim(tlim)
end

% vertical (amplitude) scale
if isempty(ylim_)
  m = max(abs(S.x));
  if m == 0, m = 1; end
  ylim([-1.1*m 1.1*m])
else
  ylim(ylim_)
end
end
