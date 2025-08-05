# Meditation Timer iOS App

A simple and elegant meditation timer app built with SwiftUI for iOS.

## Screenshots

<div align="center">
  <img src="Screenshots/Screenshot%202025-08-04%20at%205.00.51%E2%80%AFPM.png" width="250" alt="Light Mode Home Screen">
  <img src="Screenshots/Screenshot%202025-08-04%20at%205.01.00%E2%80%AFPM.png" width="250" alt="Dark Mode Home Screen">
  <img src="Screenshots/Screenshot%202025-08-04%20at%205.01.11%E2%80%AFPM.png" width="250" alt="Timer Running">
</div>

<div align="center">
  <img src="Screenshots/Screenshot%202025-08-04%20at%205.01.21%E2%80%AFPM.png" width="250" alt="Silent Only Mode">
  <img src="Screenshots/Screenshot%202025-08-04%20at%205.01.31%E2%80%AFPM.png" width="250" alt="Welcome Message">
</div>

## Features

- **Dual Meditation Modes**: Silent meditation and Mantra meditation phases
- **Customizable Duration**: Set individual timers for each meditation phase (1-60 minutes)
- **Silent-Only Mode**: Option to practice only silent meditation
- **Dark Mode Support**: Toggle between light and dark themes
- **Pause/Resume**: Pause your meditation session and resume when ready
- **Sound Notifications**: Audio cues for phase transitions
- **Welcome Message**: Encouraging message when starting meditation

## Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.0+

## Installation

1. Clone this repository
2. Open `MeditationApp.xcodeproj` in Xcode
3. Add the sound files (`switch.mp3` and `done.mp3`) to the project
4. Build and run on your iOS device or simulator

## Usage

1. Set your desired duration for Silent Meditation using the slider
2. Set your desired duration for Mantra Meditation (or enable Silent-Only mode)
3. Press "Start" to begin your meditation session
4. Use the pause button if you need to take a break
5. Press "Stop" to end the session early

## Sound Files

The app requires two MP3 files:
- `switch.mp3`: Played when transitioning from Silent to Mantra meditation
- `done.mp3`: Played when the meditation session completes

## License

This project is available under the MIT license.