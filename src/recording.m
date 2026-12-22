%%%%%%%%%%%%%%%%%%%%%%%%%
function api = recording()
  api.init_recorder      = @init_recorder;
  api.start_recording    = @start_recording;
  api.stop_and_get_audio = @stop_and_get_audio;
end

function rec = init_recorder(fs, n_bits, n_channels)
  % Verify that fs value is valid (i.e. that are supported by MPEG)
  valid_fs = [8000, 11025, 12000, 16000, 22050, 24000, 32000, 44100, 48000];
  if ~isscalar(fs) || ~isnumeric(fs) || ~any(fs == valid_fs)
    error('Invalid sampling frequency (%g Hz). Supported values: %s', ...
          fs, num2str(valid_fs));
  end

  %Verify n_bits
  if ~any(n_bits == [8, 16, 24])
    error('Invalid bit depth (%d). Use 8, 16, or 24.', n_bits);
  end

  % Verify that n_channels is either 1 (mono) or 2 (stereo)
  if ~isscalar(n_channels) || ~any(n_channels == [1, 2])
    error('Invalid channel count (%d). Use 1 (mono) or 2 (stereo).', n_channels);
  end

  % Verify at least one input device is available
  devs = audiodevinfo(1);
  if isempty(devs)
    error('No microphone input device detected.');
  end

  % Creating recording object
  rec = audiorecorder(fs, n_bits, n_channels);


end


function start_recording(rec, t_max)
  % Verify positivity of t_max
  if ~isscalar(t_max) || ~isnumeric(t_max) || t_max <= 0
    error('Maximum recording duration (t_max) must be a positive number.');
  end

  if isrecording(rec)
    warning('Recorder is already active. Ignoring duplicate start request.');
    return;
  end

  % Using asynchronous recording option
  record(rec, t_max);

end


function [x, t, actual_fs] = stop_and_get_audio(rec)
  if isrecording(rec)
    stop(rec);
  end
  x = getaudiodata(rec);
  actual_fs = rec.SampleRate;
  if isempty(x)
    t = []
    return;
  end

  % if x is two column matrix
  % collapse stereo to mono
  if size(x, 2) > 1
    x = mean(x, 2);
  end

  t = (0:length(x)-1)' / actual_fs;

end
