# DADG Labs Homebrew tap

## Handy

Install [DADG Labs Handy](https://github.com/dadg-tech/Handy) on Apple Silicon with macOS 15 or later.
Use the full cask name: `brew install --cask handy` selects a different app that also installs as `Handy.app`.
If you have that version installed, quit and uninstall it before switching.

```sh
brew install --cask dadg-tech/tap/handy
open /Applications/Handy.app
```

### Updating from 0.11.0

Handy 0.11.0 has no in-app updater. For a Homebrew installation, check this tap first:

```sh
brew update
brew outdated --cask --greedy dadg-tech/tap/handy
```

If Handy is listed, quit it and run `brew upgrade --cask --greedy dadg-tech/tap/handy`.
For a manual installation, replace the app using the [latest release ZIP](https://github.com/dadg-tech/Handy/releases/latest) instead.
Once you have a build with the Sparkle updater, check for subsequent updates inside Handy.

To compare the tap version with the latest GitHub release, run `brew livecheck --cask dadg-tech/tap/handy`.
A newer release must be added to this tap before Homebrew can install it.

## ShotSnap

Install with `brew install --cask dadg-tech/tap/shotsnap`. To upgrade an existing installation, quit ShotSnap and run:

```sh
brew update
brew upgrade --cask dadg-tech/tap/shotsnap
```

The [Update ShotSnap workflow](https://github.com/dadg-tech/homebrew-tap/actions/workflows/update-shotsnap.yml)
checks the latest stable release hourly or on manual dispatch from main. It updates the cask version
and the ARM64 ZIP's SHA-256 via a pull request and merges it if branch rules allow.
Maintainers must enable **Allow GitHub Actions to create and approve pull requests** in
[Actions settings](https://github.com/dadg-tech/homebrew-tap/settings/actions).
This updates the tap, not installed apps.

## Other Apple Silicon apps

```sh
brew tap dadg-tech/tap
brew install --cask dadg-tech/tap/localllmbar
brew install --cask dadg-tech/tap/micpin
```

[Support DADG Labs via Tribute](https://web.tribute.tg/d/WNc)
