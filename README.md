# Phosphor for Neovim

Phosphor is a dark colorscheme with green, cyan, lime, and amber accents, inspired by the Phosphor Archive theme in Rex. Its 16-color palette is used by editor highlights and Neovim's built-in terminal. It includes highlights for Tree-sitter, diagnostics, and diffs.

Use a true-color terminal or a Neovim GUI for the intended colors.

## LazyVim

Find your Neovim configuration directory with `:echo stdpath('config')`. Create `lua/plugins/phosphor.lua` inside it and add the following plugin specs.

```lua
return {
  { "LichKing-W/phosphor.nvim", lazy = true },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "phosphor",
    },
  },
}
```

If another plugin spec already sets LazyVim's `opts.colorscheme`, update that setting and keep one assignment. If you previously copied the theme into your config's `colors/` directory or registered a local checkout with `dir = ...`, move the copied theme aside or replace the local plugin spec so LazyVim uses the GitHub package.

Restart Neovim. If the plugin is missing, run `:Lazy sync` and restart. Run `:echo g:colors_name` to confirm that the active theme is `phosphor`.

## Standalone lazy.nvim

Add this entry to your existing plugin specs. If your setup imports the `plugins` module, you can save this as `lua/plugins/phosphor.lua`.

```lua
return {
  "LichKing-W/phosphor.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.opt.termguicolors = true
    vim.cmd.colorscheme("phosphor")
  end,
}
```

Restart Neovim or run `:Lazy sync` to install the plugin. The theme will load on startup.

## Built-in package manager

Clone the repository into a `pack/*/start` directory under Neovim's data directory. You can find that directory with `:echo stdpath('data')`. The commands below use its default path on Linux and macOS.

```sh
mkdir -p ~/.local/share/nvim/site/pack/themes/start
git clone https://github.com/LichKing-W/phosphor.nvim.git \
  ~/.local/share/nvim/site/pack/themes/start/phosphor.nvim
```

Add the following to your `init.lua` and restart Neovim.

```lua
vim.opt.termguicolors = true
vim.cmd.colorscheme("phosphor")
```

For `init.vim`, use `set termguicolors` and `colorscheme phosphor`. Update the package by running `git pull` inside the cloned directory.

## Loading and troubleshooting

- Run `:colorscheme phosphor` to switch to Phosphor in the current session.
- If Neovim reports `E185: Cannot find color scheme 'phosphor'`, check whether the plugin is installed. Run `:lua print(vim.inspect(vim.api.nvim_get_runtime_file("colors/phosphor.lua", true)))` to see which theme files Neovim can find.
- If the colors look wrong in a terminal, use `:set termguicolors?` to check whether true color is enabled.

Neovim discovers the theme from `colors/phosphor.lua` at the repository root. That file is the plugin's entry point.
