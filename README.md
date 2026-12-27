# Homebrew Tap — utilities by @ololx
This is a personal [Homebrew Tap](https://docs.brew.sh/Taps) containing Casks for my macOS utilities.

[![Homebrew Tap](https://img.shields.io/badge/homebrew-tap-informational)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

## 🚦 Getting Started

### Prerequisites

Before using it, make sure that follows software are installed on the local machine:

- **[Homebrew](https://brew.sh/)** - the package manager.

### Installing

#### 1. Tap the Repository

First, tap this repository using the `brew tap` command. You only need to do this once.

```sh
brew tap ololx/tools
```

#### 2. Install a Cask

Now you can install any Cask from this tap with the standard command.

```sh
brew install --cask <cask name>
```

Examples:

```sh
# install SBC Bitpool Expander
brew install --cask sbc-bitpool-expander

# install Create Symlink
brew install --cask create-symlink

# install Quick Symlink
brew install --cask ololx/tools/quick-symlink
```

#### Quick Symlink

The [0.10.5 release](https://github.com/ololx/quick-symlink/releases/tag/v0.10.5) runs on Apple Silicon only. It is ad hoc signed, so macOS may block the first launch. The cask leaves Gatekeeper and quarantine settings intact.

Homebrew installs `quick-symlink.app` in Applications by default and asks macOS to register both bundled Finder extensions. Open the app and enable **symlink actions** and **hard link actions** in the Finder extensions settings if needed.

If you installed Quick Symlink manually, check your version first. Back up the existing app outside Applications and move it out of the way before installing the cask. Keep your current copy if it is a newer development build.

Homebrew 7.0.22 warns that the Ruby hooks used for PlugInKit registration are deprecated. Homebrew developer mode rejects these hooks. Registration is best effort and leaves your choice of enabled extensions unchanged.

### Updating

To update Casks from this tap, use the standard brew upgrade command.

```sh
brew upgrade
```

To update Quick Symlink alone once a newer version is available in this tap, run

```sh
brew update
brew upgrade --cask ololx/tools/quick-symlink
```

### Uninstalling

#### Remove Cask

To remove a previously installed Cask, use the standard brew uninstall command.

```sh
brew uninstall --cask <cask name>
```

Examples:

```sh
# remove SBC Bitpool Expander
brew uninstall --cask sbc-bitpool-expander

# remove Create Symlink
brew uninstall --cask create-symlink

# unregister the Finder extensions and remove Quick Symlink, keeping preferences
brew uninstall --cask ololx/tools/quick-symlink
```

Some Casks also support zap to remove related configuration files.

```sh
brew zap --cask sbc-bitpool-expander
```

#### Untap

If you no longer want to use this tap at all, you can remove it with:

```sh
brew untap ololx/tools
```

## 🍻 Available Casks

| Cask                 | Description                                                          | Homepage |
|----------------------|----------------------------------------------------------------------|----------|
| sbc-bitpool-expander | Simple app to adjust Bluetooth SBC bitpool value                     | [GitHub](https://github.com/ololx/sbc-bitpool-expander) |
| create-symlink       | Automator Quick Action / Service to create symbolic links via Finder | [GitHub](https://github.com/ololx/create-symlink) |
| quick-symlink        | Finder extensions for symbolic links and hard links                 | [GitHub](https://github.com/ololx/quick-symlink) |

## 🐞 Reporting Issues

If you encounter a problem, please create an [Issue](https://github.com/ololx/homebrew-tools/issues) in this repository.

Before creating an issue, please run `brew update` and include the output of `brew doctor` and `brew config` in your report.

## ©️ Authors

* **Alexander A. Kropotin** - *Initial work* - [ololx](https://github.com/ololx).

## 🔏 Licensing

This project is licensed under the MIT license - see the [lisence](LICENSE) document for details.
