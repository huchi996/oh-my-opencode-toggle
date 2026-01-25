# OhMyOpenCode Toggle Tool

> A command-line tool for toggling OhMyOpenCode plugin status

## Features

- ✅ Simple CLI toggle commands
- ✅ Enable/disable OhMyOpenCode plugin
- ✅ Status checking
- ✅ Cross-platform support (Windows batch + Node.js)
- ✅ Clean directory structure

## Requirements

- Node.js

## Installation

1. Copy the project files to your OpenCode config directory (typically `C:\Users\Administrator\.config\opencode\`)

2. Use in command line:

```bash
# Check current status
omo status

# Enable OhMyOpenCode
omo on

# Disable OhMyOpenCode  
omo off

# Or use full commands
omo enable
omo disable
```

## How It Works

The tool modifies the `opencode.json` file to toggle the plugin:

- **Enabled**: `"oh-my-opencode"`
- **Disabled**: `//"oh-my-opencode"`

## License

MIT License