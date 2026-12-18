# MATLAB Multi-Voice Audio Synthesis

A MATLAB project that generates multi-voice synthesized music (`Fugue2_Synthesis.wav`) using custom ADSR envelopes and harmonic modeling.

## Features

- **Multi-Voice Synthesis:** Combines multiple melodic voices into a single synchronized audio track.
- **Harmonic Modeling:** Shapes timbre by layering fundamental frequencies with custom harmonic overtones.
- **ADSR Envelopes:** Applies Attack, Decay, Sustain, and Release envelopes to create natural note articulation and prevent abrupt clipping.
- **Audio Export:** Renders and saves the final output as a playable `.wav` file (`Fugue2_Synthesis.wav`).

## Tech Stack

- **Environment:** MATLAB
- **Core Concepts:** Signals and Systems, Digital Audio Synthesis, ADSR Envelope Shaping, Harmonic Series

## Project Structure

```text
.
├── main.m                    # Main script that builds and exports the audio
├── Fugue2_Synthesis.wav      # Generated multi-voice audio output
├── report.pdf                # Technical lab report (if included)
└── README.md