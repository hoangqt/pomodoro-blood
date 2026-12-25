# Pomodoro

A minimal Pomodoro desktop timer written in Blood with `pkg/ui` inspired by [pomodoro](https://github.com/simontran7/pomodoro).

## Requirements

- Blood 0.0.22
- Clang 16 or newer

## Run from source

```sh
blood run
```

Run from the project root so the bundled chime at `assets/chime.wav` is available. Settings, session count, and any active timer deadline are stored in `~/.pomodoro.json`.

Build a native executable with:

```sh
blood build -o build/pomodoro
```

## macOS app bundle

On Apple Silicon, create a self-contained `dist/Pomodoro.app` and ZIP with:

```sh
./scripts/package-macos.sh 0.1.0
```

The app bundle includes the chime and the Pomodoro icon. It does not depend on the launcher's current working directory. The archive is `dist/Pomodoro-macos-arm64.zip`, with a neighboring SHA-256 checksum file.

Releases are built and published by GitHub Actions when a version tag is pushed:

```sh
git tag v0.1.0
git push origin v0.1.0
```

The release workflow targets Apple Silicon macOS 15 or newer. Artifacts are ad-hoc signed, not Developer ID signed or notarized, so macOS may ask for confirmation on first launch.

## Features

Focus, short break, and long break sessions; session skipping and restarting; adjustable durations; optional automatic session starts; a completion chime; the Spacebar shortcut; and progress/title updates. An active timer resumes from its saved deadline after reopening. Sessions that expired while the app was closed advance without sound or automatic restart.
