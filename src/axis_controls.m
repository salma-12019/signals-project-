function axis_controls(ax, xDefault, xName)
% AXIS_CONTROLS  Adds boxes that set the horizontal and vertical scale of a plot.
%
%   Owner : Doaa (Frequency-Domain Analysis). Jana can reuse it for time_plot.m.
%
%   There are two ways to call it:
%
%   1) CREATE the controls (once, after making the axes):
%        axis_controls(ax, xDefault, xName)
%          ax       : the axes (plot area) to control
%          xDefault : default horizontal range, for example [0 fs/2] or [0 Tmax]
%          xName    : short name of the horizontal variable, for example 'f' or 't'
%                     (used in the labels "f min", "f max"). Optional, default 'x'.
%      It adds 4 boxes (x min, x max, y min, y max) and 2 buttons (Apply,
%      Reset) at the bottom-right of the window.
%
%   2) APPLY the values in the boxes again (after every new plot):
%        axis_controls(ax)
%      Needed because plot() resets the axis limits each time it draws.
%
%   Rules for the boxes:
%     - text that is not a number counts as an empty box
%     - empty x box      -> the default value is used
%     - both y boxes empty -> automatic vertical scale
%     - min >= max, or only one y box filled -> those boxes turn red and the
%       default / automatic scale is used instead (no crash, no pop-up)

  fig = get(ax, 'Parent');   % the window that contains the axes

  % ---------- mode 2: only apply the current values ----------
  if nargin == 1
    apply_limits(fig);
    return;
  end

  % ---------- mode 1: create the controls ----------
  if nargin < 3
    xName = 'x';
  end

  % Small helper to make one control. 'normalized' units = position given as
  % fractions of the window (0..1): [left bottom width height].
  mk = @(style, str, pos) uicontrol(fig, 'Style', style, 'String', str, ...
         'Units', 'normalized', 'Position', pos);

  mk('text', [xName ' min:'], [0.40 0.13 0.08 0.05]);
  c.xmin = mk('edit', num2str(xDefault(1)), [0.48 0.13 0.09 0.06]);
  mk('text', [xName ' max:'], [0.58 0.13 0.08 0.05]);
  c.xmax = mk('edit', num2str(xDefault(2)), [0.66 0.13 0.09 0.06]);

  mk('text', 'y min:', [0.40 0.04 0.08 0.05]);
  c.ymin = mk('edit', '', [0.48 0.04 0.09 0.06]);
  mk('text', 'y max:', [0.58 0.04 0.08 0.05]);
  c.ymax = mk('edit', '', [0.66 0.04 0.09 0.06]);

  c.apply = mk('pushbutton', 'Apply', [0.79 0.13 0.17 0.07]);
  c.reset = mk('pushbutton', 'Reset scale', [0.79 0.04 0.17 0.07]);

  c.ax       = ax;
  c.xDefault = xDefault;

  % Save the handles inside the window so the callbacks can find them later.
  setappdata(fig, 'axis_ctrl', c);

  % Callbacks: what runs when the user presses Enter in a box or clicks a button.
  set([c.xmin c.xmax c.ymin c.ymax c.apply], 'Callback', @(src, evt) apply_limits(fig));
  set(c.reset, 'Callback', @(src, evt) reset_limits(fig));

  apply_limits(fig);
end


% ======================================================================
function apply_limits(fig)
% Reads the 4 boxes and sets the axis limits.
  c = getappdata(fig, 'axis_ctrl');
  if isempty(c)
    return;               % controls were never created: nothing to do
  end
  white = [1 1 1];
  red   = [1 0.8 0.8];
  set([c.xmin c.xmax c.ymin c.ymax], 'BackgroundColor', white);

  % ----- horizontal axis -----
  xmin = read_number(c.xmin, c.xDefault(1));
  xmax = read_number(c.xmax, c.xDefault(2));
  if xmin < xmax
    xlim(c.ax, [xmin xmax]);
  else
    set([c.xmin c.xmax], 'BackgroundColor', red);   % show the mistake
    xlim(c.ax, c.xDefault);
  end

  % ----- vertical axis -----
  ymin = read_number(c.ymin, NaN);
  ymax = read_number(c.ymax, NaN);
  if isnan(ymin) && isnan(ymax)
    ylim(c.ax, 'auto');                             % both empty: automatic
  elseif ~isnan(ymin) && ~isnan(ymax) && ymin < ymax
    ylim(c.ax, [ymin ymax]);
  else
    set([c.ymin c.ymax], 'BackgroundColor', red);   % only one filled, or min >= max
    ylim(c.ax, 'auto');
  end
end


% ======================================================================
function reset_limits(fig)
% Puts the default values back in the boxes and applies them.
  c = getappdata(fig, 'axis_ctrl');
  set(c.xmin, 'String', num2str(c.xDefault(1)));
  set(c.xmax, 'String', num2str(c.xDefault(2)));
  set(c.ymin, 'String', '');
  set(c.ymax, 'String', '');
  apply_limits(fig);
end


% ======================================================================
function v = read_number(box, default)
% Turns the text of an edit box into a number. Empty box or text that is not
% a number gives NaN, and then the default is returned.
  v = str2double(get(box, 'String'));
  if isnan(v)
    v = default;
  end
end
