# SwiftBar K8s Context

A SwiftBar plugin to display and switch Kubernetes contexts from your macOS menu bar.

![Kubernetes](k8s-icon.png)

## Features

- Display current Kubernetes context in menu bar
- Show current namespace
- Switch between contexts with one click
- Auto-refresh every 5 seconds

## Requirements

- [SwiftBar](https://github.com/swiftbar/SwiftBar)
- `kubectl` installed and configured

## Installation

1. Install SwiftBar via Homebrew:
   ```bash
   brew install swiftbar
   ```

2. Copy the plugin to your SwiftBar plugins directory:
   ```bash
   cp k8s-context.5s.sh ~/Library/Application\ Support/SwiftBar/Plugins/
   cp k8s-icon.png ~/Library/Application\ Support/SwiftBar/Plugins/
   chmod +x ~/Library/Application\ Support/SwiftBar/Plugins/k8s-context.5s.sh
   ```

3. Refresh SwiftBar or restart the application

## Usage

- Click on the Kubernetes icon in your menu bar to see the current context and namespace
- Select a different context from the dropdown to switch
- The display refreshes automatically every 5 seconds

## License

MIT
