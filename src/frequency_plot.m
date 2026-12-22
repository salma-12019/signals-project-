function fig = frequency_plot(f, amplitude, phase, energy)
% FREQUENCY_PLOT  Opens the frequency-domain window (the second output window).
%
%   frequency_plot(f, amplitude, phase, energy)
%   fig = frequency_plot(...)      % optional: also returns the window handle
%
%   Owner : Doaa (Frequency-Domain Analysis)
%   Called by : gui.m / main.m, with the four outputs of signal_processing.m:
%       [f, amplitude, phase, energy] = signal_processing(voice, fs);
%       frequency_plot(f, amplitude, phase, energy);
%
%   What the user can do in this window:
%     - "Show" menu    : choose Amplitude, Phase or Energy versus frequency
%     - "dB scale" box : logarithmic vertical scale (Amplitude and Energy only)
%     - f min / f max  : horizontal (frequency) range in Hz   } made by
%     - y min / y max  : vertical range (empty = automatic)   } axis_controls.m
%     - Apply / Reset scale buttons

  % ---------------- check the inputs ----------------
  if nargin ~= 4
    error('frequency_plot: use frequency_plot(f, amplitude, phase, energy)');
  end
  n = numel(f);
  if numel(amplitude) ~= n || numel(phase) ~= n || numel(energy) ~= n
    error('frequency_plot: f, amplitude, phase and energy must have the same length');
  end

  % ---------------- the window and the plot area ----------------
  fig = figure('Name', 'Frequency Domain - Voice Spectrum', ...
               'NumberTitle', 'off', 'Position', [420 100 820 560]);
  ax = axes('Parent', fig, 'Position', [0.09 0.30 0.87 0.62]);

  % ---------------- controls on the bottom-left ----------------
  uicontrol(fig, 'Style', 'text', 'String', 'Show:', ...
            'Units', 'normalized', 'Position', [0.02 0.13 0.07 0.05]);
  h.type = uicontrol(fig, 'Style', 'popupmenu', ...
            'String', {'Amplitude', 'Phase', 'Energy'}, ...
            'Units', 'normalized', 'Position', [0.09 0.13 0.16 0.06]);
  h.db   = uicontrol(fig, 'Style', 'checkbox', 'String', 'dB scale', ...
            'Units', 'normalized', 'Position', [0.09 0.04 0.16 0.06]);
  h.ax   = ax;

  % ---------------- controls on the bottom-right (axis scales) ----------------
  axis_controls(ax, [0 f(end)], 'f');

  % ---------------- keep the data inside the window ----------------
  % setappdata stores variables in the window, so redraw() can read them later.
  d.f         = f(:);
  d.amplitude = amplitude(:);
  d.phase     = phase(:);
  d.energy    = energy(:);
  setappdata(fig, 'spectrum', d);
  setappdata(fig, 'handles', h);

  % When the menu or the tick box changes, draw again.
  set([h.type h.db], 'Callback', @(src, evt) redraw(fig));

  redraw(fig);   % first drawing (Amplitude, linear scale)
end


% ======================================================================
function redraw(fig)
% Draws the chosen spectrum with the current settings.
  d = getappdata(fig, 'spectrum');
  h = getappdata(fig, 'handles');

  choice = get(h.type, 'Value');   % 1 = Amplitude, 2 = Phase, 3 = Energy
  use_db = get(h.db, 'Value');     % 1 when "dB scale" is ticked

  switch choice
    case 1
      y = d.amplitude;  lab = 'Amplitude';
      if use_db
        y = to_db(y, 20);  lab = 'Amplitude (dB)';
      end
    case 2
      y = d.phase;      lab = 'Phase (rad)';              % dB is not used for phase
    case 3
      y = d.energy;     lab = 'Energy (per Hz)';
      if use_db
        y = to_db(y, 10);  lab = 'Energy (dB)';
      end
  end

  % The dB box makes no sense for phase, so grey it out when Phase is shown.
  if choice == 2
    set(h.db, 'Enable', 'off');
  else
    set(h.db, 'Enable', 'on');
  end

  plot(h.ax, d.f, y, 'b');
  grid(h.ax, 'on');
  xlabel(h.ax, 'Frequency (Hz)');
  ylabel(h.ax, lab);
  names = get(h.type, 'String');
  title(h.ax, [names{choice} ' spectrum']);

  axis_controls(h.ax);   % plot() reset the limits, so apply the boxes again
end


% ======================================================================
function ydb = to_db(y, factor)
% Converts to decibels: factor 20 for amplitude, 10 for energy (energy is
% amplitude squared). Values more than 120 dB below the peak are raised to
% -120 dB under the peak. Without this, bins that are exactly 0 (like 0 Hz
% after removing the DC offset) would give log10(0) = -Inf or about -300 dB
% and squash the useful part of the plot.
  floor_value = max(y) * 10^(-120/factor);
  ydb = factor * log10(max(y, floor_value) + eps);
end
