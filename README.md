# keithxc Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for macOS Apple Silicon (arm64) desktop apps by [@keithxc](https://github.com/keithxc). All casks install Developer ID signed, Apple notarized `.app` bundles into `/Applications` along with CLI wrappers in your `PATH`.

## Quick Install

Install any app directly without running `brew tap` first:

```sh
# SilexNib — Offline Markdown, Daily Notes, EPUB/PDF Books, Handwriting & mTLS 1.3 Sync
brew install --cask keithxc/tap/silex

# DeskPort — Pure-Native Remote Desktop Viewer & Host with 5K Virtual Display
brew install --cask keithxc/tap/deskport

# tio-gui — Native Serial Terminal for UART, USB-Serial & RS-485
brew install --cask keithxc/tap/tio-gui

# FloatingBall — Touch-First Floating Orb, Liquid Glass Control Center & App Launcher
brew install --cask keithxc/tap/floatingball
```

Or tap once and install by short name (on Homebrew 7+, run `brew trust keithxc/tap` if prompted to trust third-party taps):

```sh
brew tap keithxc/tap
brew trust keithxc/tap   # Homebrew 7+
brew install --cask silex deskport tio-gui floatingball
```

## Upgrade & Uninstall

```sh
brew upgrade --cask silex deskport tio-gui floatingball
brew uninstall --cask silex
```

## Available Casks

| Cask | App | Latest | macOS Requirement | CLI Commands | Website |
| --- | --- | :---: | :---: | --- | --- |
| `silex` | **SilexNib** (`Silex.app`) | `1.0.4` | Apple Silicon · macOS 14+ | `silex`, `silex-syncd` | [keithxc.github.io/silexnib](https://keithxc.github.io/silexnib/) |
| `deskport` | **DeskPort** (`DeskPort.app`) | `2.9.3` | Apple Silicon · macOS 26+ | `deskport` | [keithxc.github.io/deskport](https://keithxc.github.io/deskport/) |
| `tio-gui` | **tio-gui** (`tio-gui.app`) | `1.0.1` | Apple Silicon · macOS 26+ | `tio-gui` | [keithxc.github.io/tio-gui](https://keithxc.github.io/tio-gui/) |
| `floatingball` | **FloatingBall** (`FloatingBall.app`) | `0.3.0` | Apple Silicon · macOS 14+ | `floatingball` | [keithxc.github.io/floatingball](https://keithxc.github.io/floatingball/) |
