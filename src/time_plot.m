function h = time_plot(S, tlim, ylim_)
% TIME_PLOT  Plots the voice signal versus time with adjustable axis scales.
%   h = time_plot(S)                           -> automatic scaling
%   h = time_plot(S, [tmin tmax])              -> set time axis range (seconds)
%   h = time_plot(S, [tmin tmax], [ymin ymax]) -> also set vertical range
%   Use [] for a limit you want to leave automatic, e.g.
%   time_plot(S, [], [-0.5 0.5])  changes only the vertical scale.
%
%   S is the struct returned by compute_spectrum(x, fs).

  if nargin < 2, tlim = []; end
  if nargin < 3, ylim_ = []; end

  h = figure(1);                  % reuse the same window each time
  clf;

  plot(S.t, S.x, 'b');
  grid on;
  xlabel('Time (s)');
  ylabel('Amplitude');
  title('Voice Signal in the Time Domain');

  % Time-axis scale
  if isempty(tlim)
    xlim([S.t(1), S.t(end)]);
  else
    xlim(tlim);
  end

  % Vertical (amplitude) scale
  if isempty(ylim_)
    m = max(abs(S.x));
    if m == 0, m = 1; end
    ylim([-1.1*m, 1.1*m]);
  else
    ylim(ylim_);
  end
end
