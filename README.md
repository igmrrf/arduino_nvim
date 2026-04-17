# Arduino Neovim Plugin

A Neovim plugin to render the `arduino-tui` interface within a floating terminal or a dedicated buffer.

## Dependencies

Before using this plugin, ensure you have `arduino-tui` installed:

```bash
cargo install arduino-tui
```

## Installation

Add this repository to your plugin manager (e.g., `lazy.nvim`).

### Neovim 0.12+

```lua
vim.pack.add({
    { src="https://github.com/igmrrf/arduino_nvim", name ="arduino_nvim" }
})
-- vim.cmd.packadd("arduino_nvim")
require("arduino_nvim").setup({
    mode = "float", -- or "buffer"
    float_opts = {
        width = 0.8,
        height = 0.8,
        border = "rounded",
        title = " Arduino TUI ",
    },
})
```

### Lazy.nvim

```lua
{
  "arduino-nvim",
  dir = "igmrrf/arduino_nvim", -- if installing locally
  config = function()
    require("arduino-nvim").setup({
      mode = "float", -- or "buffer"
      float_opts = {
        width = 0.8,
        height = 0.8,
        border = "rounded",
        title = " Arduino TUI ",
      },
    })
  end
}

## Usage

Run the following command in Neovim:

```vim
:ArduinoTui
```

## Configuration

The `setup()` function accepts a table with the following options:

| Option | Default | Description |
| --- | --- | --- |
| `mode` | `"float"` | Display mode: `"float"` or `"buffer"`. |
| `cmd` | `"arduino-tui"` | The command to execute (should be in PATH). |
| `float_opts` | `{ ... }` | Options for the floating window. |

## Development

The `arduino-tui` is a standalone dependency. To modify the plugin itself, simply edit the Lua files in the `lua/` directory.
