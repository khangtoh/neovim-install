---
name: setup-lazyvim
description: Install and configure Neovim with LazyVim on macOS, Linux, or WSL. Handles dependency installation, backup of existing config, and first-launch plugin sync.
allowed-tools: Bash
---

# Setup Neovim + LazyVim

When this skill is invoked, install and configure Neovim with LazyVim on the user's machine.

## Step 0: Detect Environment

```bash
uname -s && uname -m
cat /etc/os-release 2>/dev/null | grep -E "^(ID|NAME)=" || true
```

- `Darwin` → macOS, use `brew`
- `Linux` → check distro:
  - Ubuntu/Debian → `apt`
  - Arch → `pacman`
  - Fedora/RHEL → `dnf`
- WSL → note for font installation caveats

## Step 1: Audit Existing Dependencies

Run before installing anything. Report what is installed and what is missing.

```bash
nvim --version 2>/dev/null | head -1 || echo "MISSING: nvim"
git --version 2>/dev/null | head -1 || echo "MISSING: git"
curl --version 2>/dev/null | head -1 || echo "MISSING: curl"
rg --version 2>/dev/null | head -1 || echo "MISSING: ripgrep"
fd --version 2>/dev/null | head -1 || echo "MISSING: fd"
fzf --version 2>/dev/null | head -1 || echo "MISSING: fzf"
lazygit --version 2>/dev/null | head -1 || echo "MISSING: lazygit"
gcc --version 2>/dev/null | head -1 || clang --version 2>/dev/null | head -1 || echo "MISSING: C compiler"
```

## Step 2: Install Missing Dependencies

Install only what is missing. Inform the user before using sudo.

### Required

- **neovim >= 0.11.2**
  - macOS: `brew install neovim`
  - Ubuntu/Debian: `apt` ships an outdated version — use AppImage:
    ```bash
    curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage
    chmod u+x nvim-linux-x86_64.appimage
    sudo mv nvim-linux-x86_64.appimage /usr/local/bin/nvim
    ```
  - Arch: `sudo pacman -S neovim`
  - Fedora: `sudo dnf install neovim`

- **git >= 2.19.0** — standard package manager
- **curl** — standard package manager
- **C compiler** (gcc or clang) — required by nvim-treesitter

### Recommended

- **ripgrep** — live grep in fzf-lua
  - macOS: `brew install ripgrep` | apt: `sudo apt install ripgrep` | pacman: `sudo pacman -S ripgrep`
- **fd** — fast file finding
  - macOS: `brew install fd` | apt: `sudo apt install fd-find && ln -sf $(which fdfind) ~/.local/bin/fd` | pacman: `sudo pacman -S fd`
- **fzf >= 0.25.1** — fuzzy finder
  - macOS: `brew install fzf` | apt: `sudo apt install fzf` | pacman: `sudo pacman -S fzf`
- **lazygit** — git TUI
  - macOS: `brew install lazygit`
  - Linux:
    ```bash
    LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep '"tag_name"' | sed 's/.*"v\([^"]*\)".*/\1/')
    curl -Lo /tmp/lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
    tar xf /tmp/lazygit.tar.gz -C /tmp lazygit
    sudo install /tmp/lazygit /usr/local/bin
    ```

### Nerd Font

Required for icons. Cannot be fully automated everywhere.
- macOS: `brew install --cask font-jetbrains-mono-nerd-font`
- Linux/WSL: Download from https://www.nerdfonts.com, install manually, then set your terminal emulator to use it.

## Step 3: Backup Existing Neovim Config

Always run before touching config files:

```bash
STAMP=$(date +%Y%m%d%H%M%S)
mv ~/.config/nvim ~/.config/nvim.bak.$STAMP 2>/dev/null && echo "Backed up ~/.config/nvim" || echo "No existing config"
mv ~/.local/share/nvim ~/.local/share/nvim.bak.$STAMP 2>/dev/null || true
mv ~/.local/state/nvim ~/.local/state/nvim.bak.$STAMP 2>/dev/null || true
mv ~/.cache/nvim ~/.cache/nvim.bak.$STAMP 2>/dev/null || true
```

## Step 4: Install LazyVim Starter

```bash
git clone https://github.com/LazyVim/starter ~/.config/nvim
rm -rf ~/.config/nvim/.git
ls ~/.config/nvim/
```

Expected output includes: `init.lua`, `lua/`, `lazyvim.json`

## Step 5: Headless Plugin Sync

```bash
nvim --headless "+Lazy! sync" +qa 2>&1 | tail -5
```

This takes 1–3 minutes. If it fails, suggest the user open `nvim` manually and let plugins install on first launch.

## Step 6: Verify

```bash
nvim --version | head -3
ls ~/.config/nvim/lua/
```

Confirm: Neovim >= 0.11.2 and config directory is populated.

## Step 7: Summary & Next Steps

Print a summary:
- ✅ What was installed
- ⚠️ What needs manual action (Nerd Font, terminal font config)
- ❌ Any errors with resolution steps

Then show the user:

### Essential Keymaps

| Key | Action |
|-----|--------|
| `<Space>` | Leader — opens which-key |
| `<Space>ff` | Find files |
| `<Space>fg` | Live grep |
| `<Space>e` | File explorer |
| `<Space>gg` | lazygit |
| `<Space>cm` | Mason (install LSP servers) |
| `<Space>l` | Lazy plugin manager |
| `K` | Hover docs |

### Customize

| Path | Purpose |
|------|---------|
| `~/.config/nvim/lua/plugins/` | Add/override plugins |
| `~/.config/nvim/lua/config/options.lua` | Editor options |
| `~/.config/nvim/lua/config/keymaps.lua` | Custom keymaps |

### Links
- https://www.lazyvim.org
- https://www.lazyvim.org/extras
- https://github.com/LazyVim/LazyVim/discussions
