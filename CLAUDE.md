# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

SwiftBar plugin that displays and manages Kubernetes contexts from the macOS menu bar.

## Architecture

Single bash script (`k8s-context.5s.sh`) following SwiftBar/xbar plugin format:
- Filename pattern `name.{time}.sh` defines refresh interval (5 seconds)
- xbar metadata in comments for plugin discovery
- Output format: first line = menu bar display, `---` separators, subsequent lines = dropdown items
- Menu item parameters: `| bash='cmd' param1='x' terminal=false refresh=true`

## Testing

```bash
# Test plugin output locally
./k8s-context.5s.sh

# Validate kubectl connectivity
kubectl config current-context
kubectl config get-contexts
```

## Deployment

```bash
cp k8s-context.5s.sh ~/Library/Application\ Support/SwiftBar/Plugins/
chmod +x ~/Library/Application\ Support/SwiftBar/Plugins/k8s-context.5s.sh
```
