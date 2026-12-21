
function gui()

  % Create the main application window
  fig = figure(
    'name', 'Voice Spectrum Analyzer',
    'numbertitle', 'off',
    'position', [300 200 500 350]
  );

  % Application title
  uicontrol(fig, ...
    'style', 'text', ...
    'string', 'Voice Spectrum Analyzer', ...
    'position', [100 295 300 30], ...
    'fontsize', 16);

  % Maximum recording time label
  uicontrol(fig, ...
    'style', 'text', ...
    'string', 'Maximum Recording Time (seconds):', ...
    'position', [40 240 250 25]);

  % Maximum recording time input
  Tmax_box = uicontrol(fig, ...
    'style', 'edit', ...
    'string', '5', ...
    'position', [310 240 120 30]);

  % Sampling frequency label
  uicontrol(fig, ...
    'style', 'text', ...
    'string', 'Sampling Frequency (Hz):', ...
    'position', [40 190 250 25]);

  % Sampling frequency input
  fs_box = uicontrol(fig, ...
    'style', 'edit', ...
    'string', '44100', ...
    'position', [310 190 120 30]);

  % Status message
  status_text = uicontrol(fig, ...
    'style', 'text', ...
    'string', 'Ready to record', ...
    'position', [100 130 300 25]);

  % Create a place to store the recorder
  handles.recorder = [];
  handles.Tmax_box = Tmax_box;
  handles.fs_box = fs_box;
  handles.status_text = status_text;

  guidata(fig, handles);

  % Record button
  uicontrol(fig, ...
    'style', 'pushbutton', ...
    'string', 'Record', ...
    'position', [100 60 120 45], ...
    'callback', @start_recording);

  % Stop button
  uicontrol(fig, ...
    'style', 'pushbutton', ...
    'string', 'Stop', ...
    'position', [270 60 120 45], ...
    'callback', @stop_recording);


  % Function that starts recording
  function start_recording(~, ~)

    handles = guidata(fig);

    % Check the user's inputs
    [valid, Tmax, fs, message] = validate_inputs( ...
      get(handles.Tmax_box, 'string'), ...
      get(handles.fs_box, 'string'));

    if ~valid
      errordlg(message, 'Invalid Input');
      return;
    endif

    % Create the audio recorder
    handles.recorder = audiorecorder(fs, 16, 1);

    % Start recording without freezing the GUI
    record(handles.recorder, Tmax);

    % Update the stored handles
    guidata(fig, handles);

    set(handles.status_text, 'string', 'Recording...');

  endfunction


  % Function that stops recording
  function stop_recording(~, ~)

    handles = guidata(fig);

    % Check whether recording has started
    if isempty(handles.recorder)
      errordlg('Start recording first.', 'Error');
      return;
    endif

    % Stop the recording
    stop(handles.recorder);

    % Get the recorded voice
    voice = getaudiodata(handles.recorder);

    % Get the sampling frequency
    fs = str2double(get(handles.fs_box, 'string'));

    % Create the time vector
    t = (0:length(voice)-1) / fs;

    % Update the status
    set(handles.status_text, 'string', 'Recording finished!');

    % Send the signal to the time-domain plotting function
    time_plot(t, voice);

    % Process the signal
    [f, amplitude, phase, energy] = signal_processing(voice, fs);

    % Send the results to the frequency-domain plotting function
    frequency_plot(f, amplitude, phase, energy);

  endfunction

endfunction
