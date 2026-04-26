# AK6601's Custom LazyVim Configuration

This is an archive of my Neovim configuration. It is built on the **LazyVim** framework and optimized for high-performance web development and Markdown writing.

## Highlights

- **Blazing Fast**: Startup time is ~28ms thanks to aggressive lazy-loading.
- **Aesthetic**: Uses the **Solarized Osaka** theme with full transparency and undercurl support.
- **Visual Feedback**: Includes `incline.nvim` for floating statuslines and `nvim-highlight-colors` for real-time CSS/Tailwind color previews.
- **Surgical Editing**: Custom "black-hole" mappings (like `x`) to protect the system clipboard.

## Signature Keymaps

### Telescope (The `;` Prefix)

- `;f` - Find files
- `;r` - Live grep (search text)
- `;e` - Show diagnostics
- `;s` - Search Treesitter symbols (headings/functions)
- `sf` - Floating File Browser
- `\\` - Switch buffers

### Window & Tab Management

- `ss` / `sv` - Horizontal / Vertical splits
- `sh` / `sj` / `sk` / `sl` - Move focus between windows
- `te` - New tab
- `<Tab>` / `<S-Tab>` - Cycle through tabs

### Markdown

- `<leader>mp` - Toggle live browser preview

## Tech Stack

- **Framework**: [LazyVim](https://www.lazyvim.org/)
- **LSP UI**: Lspsaga.nvim
- **Languages**: TypeScript, Tailwind CSS, JSON, Lua, Markdown
- **Formatting**: Prettier, ESLint, Stylua

## Structure

- `init.lua`: Entry point.
- `lua/config/`: Core options, keymaps, and autocommands.
- `lua/plugins/`: Custom plugin overrides and additions.

---

_last Update on April 26, 2026_
