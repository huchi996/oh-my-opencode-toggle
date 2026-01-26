# OhMyOpenCode Toggle Tool - Scripts

> Scripts for installing, uninstalling, and running the OhMyOpenCode Toggle Tool

## Features

- ✅ Automated installation for Windows/macOS/Linux
- ✅ Clean uninstallation
- ✅ Global command support
- ✅ Cross-platform compatibility

## Files

### Installation Scripts

- **install.bat** - Windows installation script
- **install.sh** - macOS/Linux installation script

### Uninstallation Scripts

- **uninstall.bat** - Windows uninstallation script
- **uninstall.sh** - macOS/Linux uninstallation script

### Wrapper Scripts

- **omo.bat** - Windows command wrapper (references src/omo-toggle.js)
- **omo.sh** - macOS/Linux command wrapper (references src/omo-toggle.js)

## How It Works

### Installation

1. **Copies source code**: Copies `../src/` directory to `~/.config/opencode/src/`
2. **Creates wrapper**: Copies wrapper script to `~/.config/opencode/omo` (or omo.bat on Windows)
3. **Sets global command**: Creates symbolic link (Linux/macOS) or PATH entry (Windows)

### Wrapper Scripts

Both `omo.bat` and `omo.sh` redirect to the main JavaScript script:

```batch
# Windows (omo.bat)
cd /d "%~dp0..\src"
node omo-toggle.js %*
```

```bash
# macOS/Linux (omo.sh)
cd "$SCRIPT_DIR/../src"
node omo-toggle.js "$@"
```

## Requirements

- Node.js (must be installed globally)
- Write permissions for:
  - `~/.config/opencode/` directory
  - `/usr/local/bin/` (Linux/macOS) or `%USERPROFILE%\bin` (Windows)

## License

MIT License
