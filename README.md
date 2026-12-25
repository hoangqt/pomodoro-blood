# Pomodoro

A minimal Pomodoro desktop timer written in Blood with `pkg/ui` inspired by [pomodoro](https://github.com/simontran7/pomodoro).

## Requirements

- Blood 0.0.22
- Clang 16 or newer

## Run

```sh
blood run
```

Run the command from the project root so the bundled chime at `assets/chime.wav` is available. The app stores settings, the focus count, and any active timer deadline in `~/.pomodoro.json` (or the Windows user profile directory).

Build a native executable with:

```sh
blood build -o build/pomodoro
```
