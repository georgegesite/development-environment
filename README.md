## Setup
- NVIM: C:\Users\{user}\AppData\Local\nvim\init.lua
- ALACRITTY: C:\Users\{user}\AppData\Roaming\alacritty\alacritty.toml

## Telescope in Neovim

This Neovim config includes Telescope for finding files, searching their contents, and switching between open buffers. With Neovim 0.12 or newer and Git available, copy `init.lua` and `nvim-pack-lock.json` into `$env:LOCALAPPDATA\nvim`. Neovim installs the plugins on the next launch.

Install ripgrep for text search from PowerShell, then reopen Alacritty so it picks up the updated PATH.

```powershell
winget install --id BurntSushi.ripgrep.MSVC --exact
```

| Keys in Normal mode | Action |
| --- | --- |
| `Space f f` | Find a file by name |
| `Space f g` | Search text inside files |
| `Space f b` | Switch between open buffers |
| `Space f h` | Search Neovim help |
| `Space f r` | Resume the last Telescope search |

Start Neovim from the folder you want to search. In a picker, type to filter the results and press Enter to open the selection.
