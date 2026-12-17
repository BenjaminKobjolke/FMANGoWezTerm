# GoWezterm

_This is a Windows plugin for [fman](https://fman.io/), a dual pane file manager. It provides commands for working with [WezTerm](https://wezterm.org/), a powerful cross-platform terminal emulator, and network paths._

## Commands

### GoWezterm

Opens the current directory in a new WezTerm window. The shell and any startup prompt depend on your WezTerm `default_prog` configuration. The sample configuration below uses the included `scripts/pdir.bat` and `scripts/pick_agent.bat` to show a `[C]laude or [P]i:` prompt.

### GoWeztermClaude

Same as GoWezterm, but launches straight into Claude, skipping the prompt.

### GoWeztermPi

Same as GoWezterm, but launches straight into Pi, skipping the prompt.

### GoWeztermDualPanes

Opens both fman panes (left and right) in a single WezTerm window with horizontal split panes. The left fman pane will be opened in the left WezTerm pane, and the right fman pane will be opened in the right WezTerm pane.

**Requirements:**
- Both panes in fman must be open
- Works with both local and network paths
- Automatically handles network path mapping for both panes

### MapNetworkDrive

Use the Command Palette to run the "map_network_drive" command. This command:

1. Maps the current network path to a drive letter (using an existing mapping or creating a new one)
2. Navigates to the mapped path in fman

## Select terminal and F9

GoWezterm includes a WezTerm entry for fman's **Select terminal** command. This requires an fman++ version with plugin terminal preset support (#20449) and WezTerm installed in `C:\Program Files\WezTerm` (the same path GoWezterm's own commands use); fman shows the entry only when `C:\Program Files\WezTerm\wezterm-gui.exe` exists. After updating the plugin, reload it or restart fman, open the Command Palette, run **Select terminal**, and choose **WezTerm**. Press **F9** in a pane to open WezTerm in that pane's folder.

With **Auto** selected, fman keeps Core's built-in terminal preference order. Choosing **WezTerm** explicitly makes it the terminal launched by F9. This preset launches through fman's Core terminal support and uses the startup behavior from your WezTerm configuration. It does not use GoWezterm's fixed executable path, agent overrides, or network path mapping; the existing GoWezterm commands keep those features.

### Network Path Handling

When using the plugin with network paths (e.g., `\\SERVER\Share\Folder`), the plugin will:

1. Check if the network path is already mapped to a drive letter using `net use`
2. If a mapping exists:
   - Extract the drive letter (e.g., V:)
   - Construct a new path using the drive letter and the remaining path
   - Update the active pane in fman to the new path
   - Launch WezTerm with this new path
3. If no mapping exists:
   - Find a free drive letter starting from Z and counting backwards
   - Use `net use` to create a new network mapping
   - Update the active pane in fman to the new path
   - Launch WezTerm with the new mapped path

This improves compatibility with applications that don't handle UNC paths well and ensures proper handling of paths with spaces or special characters. Additionally, it keeps both fman and WezTerm in sync by updating the active pane in fman to the new drive letter path.

## Configuration

You can customize WezTerm using your `.wezterm.lua` file. Below is a basic sample configuration that works well with this plugin, including the `default_prog` wiring to `scripts/pdir.bat` and `scripts/pick_agent.bat`.

### Sample `.wezterm.lua`

```lua
local wezterm = require 'wezterm'
local config = {}

if wezterm.config_builder then
  config = wezterm.config_builder()
end

-- Basic settings
config.color_scheme = 'AdventureTime'
config.font = wezterm.font('JetBrains Mono')
config.font_size = 11.0

-- Scripts live in the plugin repo, not a system path dir
local scripts_dir = "C:\\Users\\<you>\\AppData\\Roaming\\fman\\Plugins\\User\\FMANGoWezTerm\\go_wezterm\\scripts\\"

config.default_prog = {
  "C:\\Windows\\System32\\cmd.exe",
  "/k",
  scripts_dir .. "pdir.bat && " .. scripts_dir .. "pick_agent.bat",
}

return config
```

## Notes

This plugin assumes that WezTerm executable is located at `C:\Program Files\WezTerm\wezterm-gui.exe`. Please report if something goes wrong.
