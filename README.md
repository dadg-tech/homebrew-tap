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

## Other Apple Silicon apps

```sh
brew tap dadg-tech/tap
brew install --cask dadg-tech/tap/localllmbar
brew install --cask dadg-tech/tap/micpin
brew install --cask dadg-tech/tap/shotsnap
```

[Support DADG Labs via Tribute](https://web.tribute.tg/d/WNc)
