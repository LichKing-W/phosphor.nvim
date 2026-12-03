# Phosphor for Neovim

Phosphor 是一套深色 Neovim 配色，以绿色为主，搭配青色、黄绿色和琥珀色。原有的 16 个 ANSI 色值用于编辑器高亮，也会应用到 Neovim 内置终端。

## 安装前

使用支持真彩色的终端，或支持 RGB 颜色的 Neovim GUI。下方任选一种安装方式。如果仓库是私有的，需要用有访问权限的 GitHub 账号登录。使用 HTTPS 拉取时，可以通过 GitHub CLI 为 Git 配置凭据。

```sh
gh auth login
gh auth setup-git --hostname github.com
```

## LazyVim

在 Neovim 中运行 `:echo stdpath('config')` 查看配置目录。在该目录下创建 `lua/plugins/phosphor.lua`，写入以下内容。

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

如果已有同名配置文件，用上面的内容替换旧配置。若其他插件配置也设置了 LazyVim 的 `opts.colorscheme`，将它们合并为一处。如果配置目录中已有 `colors/phosphor.lua`，将那个本地副本移出配置目录，以便 Neovim 从插件仓库加载主题。

重启 Neovim。若插件尚未安装，运行 `:Lazy sync` 后再次启动。运行 `:echo g:colors_name`，应显示 `phosphor`。

## 独立的 lazy.nvim

将以下插件条目加入现有的 lazy.nvim spec 列表。若你的 setup 使用 `{ import = "plugins" }`，也可以把该条目放进 `lua/plugins/phosphor.lua` 返回的列表中。

```lua
{
  "LichKing-W/phosphor.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.opt.termguicolors = true
    vim.cmd.colorscheme("phosphor")
  end,
},
```

重启 Neovim，或先运行 `:Lazy sync` 安装，再重启。

## 手动安装

运行 `:echo stdpath('config')` 确认配置目录。下面的命令使用 Linux 和 macOS 上的默认路径；如果你设置过 `XDG_CONFIG_HOME` 或 `NVIM_APPNAME`，请用 Neovim 显示的实际路径替换 `~/.config/nvim`。

```sh
git clone https://github.com/LichKing-W/phosphor.nvim.git
mkdir -p ~/.config/nvim/colors
cp phosphor.nvim/colors/phosphor.lua ~/.config/nvim/colors/phosphor.lua
```

在 Neovim 的 `init.lua` 中加入以下两行，使主题在启动时生效。

```lua
vim.opt.termguicolors = true
vim.cmd.colorscheme("phosphor")
```

使用 `init.vim` 时，改用以下写法。

```vim
set termguicolors
colorscheme phosphor
```

更新时，在克隆的仓库里执行 `git pull`，然后重新复制 `colors/phosphor.lua`。

## 检查加载结果

- 运行 `:colorscheme phosphor`，可在当前会话切换到 Phosphor。
- 如果收到 `E185: Cannot find color scheme 'phosphor'`，运行 `:lua print(vim.inspect(vim.api.nvim_get_runtime_file("colors/phosphor.lua", true)))` 查看 Neovim 能找到哪些主题文件。使用 lazy.nvim 时，先执行 `:Lazy sync` 并重启。
- 如果终端里的颜色不如预期，运行 `:set termguicolors?` 确认真彩色设置。
