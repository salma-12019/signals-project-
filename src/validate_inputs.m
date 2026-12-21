
function [valid, Tmax, fs, message] = validate_inputs(Tmax_text, fs_text)

  % Convert the text entered by the user into numbers
  Tmax = str2double(Tmax_text);
  fs = str2double(fs_text);

  % Assume the inputs are valid at first
  valid = true;
  message = "";

  % Check the maximum recording time
  if isnan(Tmax) || Tmax <= 0
    valid = false;
    message = "Enter a valid recording time greater than zero.";

  % Check the sampling frequency
  elseif isnan(fs) || fs < 8000 || fs > 192000
    valid = false;
    message = "Sampling frequency must be between 8000 and 192000 Hz.";
  endif

endfunction

