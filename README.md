# Smart tabs for Neovim

File and buffer navigation across tabs and splits, with a tabline and protection for unsaved buffers. The package requires `nvim-editor-core` on the runtime path. Call `require("nvim_smart_tabs").setup()` for the tabline and commands. Profiles can configure behavior with `configure(opts)` before setup and use recommended keys from `nvim_smart_tabs.actions`.

<!-- package-keys -->
## Developer profile shortcuts

`<leader>` is Space.

| Key | Mode | Action |
| --- | --- | --- |
| `<leader>bb` | n | Buffer list |
| `<leader>bl` | n | Buffer list |
| `<leader>tn` | n | New tab |
| `<leader>tq` | n | Close current tab |
| `<leader>tQ` | n | Discard and close current tab |
| `<leader>tc` | n | Close saved tabs |
| `<leader>to` | n | Close other tabs |
| `<leader>tl` | n | Tab list |
| `<leader>th` | n | Move tab left |
| `<leader>tj` | n | Move tab right |
| `<leader>ta` | n | Quit editor |
| `<F5>` | n | Previous tab |
| `<F6>` | n | Next tab |
| `<F8>` | n | Tab list |
| `<F10>` | n | Buffer list |

#### Open files (Space bl / bb / F10)

| Key | Mode | Action |
| --- | --- | --- |
| `Text` | i | Digits filter any part of buffer IDs; other text filters paths; % current, + unsaved, h hidden |
| `<C-n> / <C-j> / <Down>` | i | Next file |
| `<C-p> / <C-k> / <Up>` | i | Previous file |
| `j / k` | n | Next / previous file |
| `<CR>` | n/i | Open the selected match in its existing window or a tab |
| `<Esc>` | i | Leave Insert mode; press again to close |
| `q / <Esc>` | n | Close without changing files or tabs |

#### Tab list (Space tl / F8)

| Key | Mode | Action |
| --- | --- | --- |
| `/ / i / <Tab>` | n | Focus the tab filter |
| `j / k` | n | Next / previous tab in the list |
| `<CR>` | n/i | Switch to the selected tab |
| `d` | n | Close selected tab with unsaved-work protection |
| `<Down> / <C-n> / <C-j>` | i | Next tab while filtering |
| `<Up> / <C-p> / <C-k>` | i | Previous tab while filtering |
| `<Esc> / <Tab>` | i | Return from filter to the list |
| `<C-c>` | i | Close the tab list |
| `q / <Esc>` | n | Close the tab list |
<!-- /package-keys -->
