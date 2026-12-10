# TF2 Classified Item Schema Updater

Automatically searches for your TF2 Classified installation and updates/installs the item schema.

## Features

- 🔍 Automatically scans all drives for TF2 Classified installation
- 📥 Downloads latest item schema from GitHub Gist
- 🔄 **Auto-updater**: Checks for script updates from GitHub and installs them automatically
- 📊 Progress bars for downloads and disk scanning
- 🎯 Two installation location options:
  - `scripts/items/`
  - `custom/itemschema/scripts/items/`
- 🔄 Smart detection of existing schema (Update/Reinstall options)
- ✨ Clean, user-friendly menu interface

## Auto-Update Feature

The script automatically checks for updates when you run it:
- Compares your version with the latest on GitHub
- Prompts you to update if a new version is available
- Backs up your current version before updating
- Automatically restarts with the new version after update

You can skip updates if you prefer to stay on your current version.

## Requirements

- **Python 3.6+** (Download from: https://python.org/downloads/)
- **requests** library (automatically installed by the .bat file)

## Installation

1. Download both files to the same folder:
   - `tf2_schema_updater.py`
   - `TF2_Schema_Updater.bat`

2. Make sure Python is installed on your system

## Usage

### Method 1: Using the Batch File (Easiest for Windows)

Simply double-click `TF2_Schema_Updater.bat`

The batch file will:
- Check if Python is installed
- Install the `requests` package if needed
- Run the updater script

### Method 2: Using Python Directly

Open Command Prompt or Terminal and run:

```bash
# Install requests if you haven't already
pip install requests

# Run the script
python tf2_schema_updater.py
```

## How It Works

1. **Disk Scanning**: The script searches all available drives for TF2 installations
   - Checks common Steam library locations
   - Finds folders like "Team Fortress 2/tf"

2. **Schema Detection**: Checks if item schema is already installed
   - If **not installed**: Shows "Install" or "Quit" options
   - If **already installed**: Shows "Update" or "Reinstall" options

3. **Location Selection**: Choose where to install:
   - Option 1: `scripts/items/` (standard location)
   - Option 2: `custom/itemschema/scripts/items/` (custom folder)

4. **Download & Install**: Downloads from the GitHub Gist and installs to your chosen location

## Troubleshooting

### Window Closes Immediately
If the batch file closes right away:

**Option 1:** Use the simple launcher
- Run `SIMPLE_LAUNCHER.bat` instead - it will stay open

**Option 2:** Run directly with Python
- Open Command Prompt (Windows Key + R, type `cmd`, press Enter)
- Navigate to the folder: `cd "C:\path\to\your\folder"`
- Run: `python tf2_schema_updater.py`

**Option 3:** Check Python manually
- Open Command Prompt
- Type: `python --version`
- If you see an error, Python isn't in PATH

### "Python is not installed or not in PATH"
- Download Python from https://python.org/downloads/
- During installation, **check the box** "Add Python to PATH"
- Restart your computer after installation
- To verify: Open new Command Prompt and type `python --version`

### "No TF2 installation found"
- Make sure TF2 Classified is installed
- Check if your installation is in a non-standard location
- The script searches common Steam library paths automatically

### "Download failed"
- Check your internet connection
- Make sure the GitHub Gist URL is accessible
- Try running the script as administrator

### Permission Errors
- Run the script as administrator (right-click → "Run as administrator")
- Make sure TF2 Classified is not running when updating

## Source

**GitHub Repository**: https://github.com/kaangunduzlu-code/tf2classified_itemschema_updater

Item schema downloaded from: https://gist.github.com/kaangunduzlu-code/cad0897491d7d397d0ec279d235141c3

The auto-updater checks this repository for new versions.

## Notes

- The script creates directories if they don't exist
- Existing `items_game.txt` files will be overwritten when updating/reinstalling
- The script is safe to run multiple times
- Works on Windows (batch file included) and other OS (run Python directly)

## License

Free to use and modify.
