# signals-project-
voice spectrum analyser
# ECE231 – Voice Spectrum Analyzer

## 1. Project Overview

The Voice Spectrum Analyzer is an interactive application developed using GNU Octave for the ECE231 Signals and Systems course.

The application records the user's voice through a microphone for a specified duration and sampling frequency. It then analyzes the recorded signal in both the time and frequency domains.

The project demonstrates the use of sampling, Fourier Transform (FFT), amplitude spectrum, phase spectrum, and energy spectrum.

## 2. Project Objectives

- Capture voice signals through a microphone.
- Allow users to specify the maximum recording time (Tmax).
- Allow users to specify the sampling frequency (Hz).
- Display the recorded voice signal in the time domain.
- Calculate and display the frequency spectrum using FFT.
- Display amplitude, phase, and energy spectra.
- Allow users to adjust horizontal and vertical graph scales.
- Provide an interactive graphical user interface (GUI).

## 3. Main Features

### Voice Recording
- User-defined maximum recording duration.
- User-defined sampling frequency.
- Record and Stop buttons.
- Microphone input.

### Time-Domain Analysis
- Displays signal amplitude versus time.
- Adjustable horizontal time axis.
- Adjustable vertical amplitude axis.

### Frequency-Domain Analysis
- Uses FFT to calculate the frequency components.
- Displays amplitude spectrum.
- Displays phase spectrum.
- Displays energy spectrum.
- Adjustable frequency and vertical axes.

## 4. Technologies Used

- **GNU Octave:** Main programming environment.
- **Octave GUI Functions:** Interface development.
- **Signal Processing:** FFT and frequency-domain analysis.
- **GitHub:** Source code management and team collaboration.
- **GitHub Desktop:** Version control and synchronization.

## 5. Project Structure

```text
ECE231-Voice-Spectrum-Analyzer/
│
├── src/
│   ├── main.m
│   ├── gui.m
│   ├── recording.m
│   ├── signal_processing.m
│   ├── time_plot.m
│   ├── frequency_plot.m
│   ├── axis_controls.m
│   └── validate_inputs.m
│
├── tests/
│   ├── test_microphone.m
│   ├── test_fft.m
│   └── test_plots.m
│
├── docs/
│   ├── screenshots/
│   ├── project_report.pdf
│   └── presentation.pdf
│
├── README.md
└── .gitignore
```

## 6. Installation Requirements

1. Install GNU Octave.
2. Ensure that a working microphone is connected.
3. Install the required Octave packages, if needed.
4. Clone or download this repository.
5. Open the project folder in Octave.

## 7. How to Run the Application

1. Open GNU Octave.
2. Set the working directory to the project folder.
3. Add the source folder to the Octave path:

```octave
addpath("src");
```

4. Run the main application:

```octave
main
```

5. Enter the maximum recording time and sampling frequency.
6. Click Record to capture your voice.
7. Click Stop to finish recording, or wait until Tmax is reached.
8. View the time-domain and frequency-domain results.
9. Adjust the graph scales and spectrum display options.

## 8. Team Contribution Guidelines

To keep the project organized and avoid conflicts, each team member should work on their assigned files.

### General Rules

- Work on your assigned module.
- Do not modify another member's files without coordination.
- Test your code before uploading it.
- Use clear and descriptive commit messages.
- Synchronize your work with the GitHub repository.
- Communicate any errors or changes that may affect other modules.

### GitHub Workflow

1. Open the project using GitHub Desktop.
2. Make changes to your assigned files.
3. Review the modified files.
4. Write a descriptive commit message.
5. Commit your changes.
6. Push your changes to GitHub.
7. Coordinate with the team before merging changes into the main application.

### Suggested Commit Messages

- `Added microphone recording functionality`
- `Implemented FFT calculations`
- `Created main GUI`
- `Added time-domain visualization`
- `Added frequency-domain visualization`
- `Implemented graph axis controls`
- `Added input validation`
- `Fixed recording errors`
- `Updated project documentation`

## 9. Testing

The `tests/` directory contains individual tests for the main project components:

- `test_microphone.m`: Checks microphone recording functionality.
- `test_fft.m`: Checks FFT calculations.
- `test_plots.m`: Checks graph generation.

Each module should be tested independently before integration into the main application.

## 10. Project Deliverables

The final project submission includes:

- A PDF report describing the implementation and project elements.
- Screenshots of the graphical user interface.
- Source code included as an appendix to the report.
- Octave source files submitted on Moodle.
- A 10-minute team presentation demonstrating the project and individual contributions.

## 11. Course Information

**Course:** ECE231 – Signals and Systems  
**Project:** Voice Spectrum Analyzer  
**Programming Environment:** GNU Octave  
**Repository:** ECE231-Voice-Spectrum-Analyzer

---

*Developed as part of the ECE231 Signals and Systems course project.*
