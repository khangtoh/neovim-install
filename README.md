# neovim-install

**A Claude Code skill that installs Neovim + LazyVim on your machine.**

Once installed, type `/setup-lazyvim` in any Claude Code session. Claude will handle everything — OS detection, dependency installation, config backup, LazyVim setup, and first-launch plugin sync.

---

## Install via Claude Code (recommended)

Open Claude Code in any directory and paste this prompt:

```
Install neovim-install: run git clone https://github.com/YOUR_USERNAME/neovim-install.git ~/.claude/skills/neovim-install && cd ~/.claude/skills/neovim-install && ./setup-skill.sh
```

Claude will clone the repo, run the setup script, and confirm the skill is registered. Then run:

```
/setup-lazyvim
```

---

## Install manually (optional)

If you prefer to do it yourself without Claude:

**Step 1 — Clone the repo into your Claude skills directory:**

```bash
git clone https://github.com/YOUR_USERNAME/neovim-install.git ~/.claude/skills/neovim-install
```

**Step 2 — Run the setup script to register the skill:**

```bash
cd ~/.claude/skills/neovim-install && ./setup-skill.sh
```

This creates a symlink at `~/.claude/skills/setup-lazyvim` pointing to the skill inside the repo. Claude Code will now discover `/setup-lazyvim` globally.

**Step 3 — Open Claude Code and run the skill:**

```bash
claude
```

```
/setup-lazyvim
```

---

## Update

```bash
cd ~/.claude/skills/neovim-install && git pull && ./setup-skill.sh
```

---

## Uninstall

```bash
rm ~/.claude/skills/setup-lazyvim
rm -rf ~/.claude/skills/neovim-install
```

To also remove the Neovim config installed by the skill:

```bash
rm -rf ~/.config/nvim ~/.local/share/nvim ~/.local/state/nvim ~/.cache/nvim
```

> Your original config was backed up to `~/.config/nvim.bak.TIMESTAMP` during setup.

---

## What the skill does

When you run `/setup-lazyvim`, Claude will:

1. **Detect your OS** and pick the right package manager (`brew`, `apt`, `pacman`, `dnf`)
2. **Audit installed tools** — only installs what's missing
3. **Back up your existing Neovim config** with a timestamp
4. **Install Neovim >= 0.11.2** — uses AppImage on Ubuntu/Debian where `apt` ships an outdated version
5. **Install recommended tools** — ripgrep, fd, fzf, lazygit
6. **Clone the LazyVim starter** into `~/.config/nvim`
7. **Run headless plugin sync** so everything is ready before first launch
8. **Print a summary** with next steps, keymaps, and customization pointers

### Tools installed

| Tool | Required | Purpose |
|------|----------|---------|
| Neovim >= 0.11.2 | ✅ | Editor |
| git >= 2.19.0 | ✅ | Plugin management |
| curl | ✅ | Downloads |
| C compiler | ✅ | nvim-treesitter |
| ripgrep | Recommended | Live grep |
| fd | Recommended | File finding |
| fzf | Recommended | Fuzzy finder |
| lazygit | Recommended | Git TUI |
| Nerd Font v3+ | Manual | Icons |

> **Nerd Fonts** require terminal GUI access and can't be fully automated. On macOS the skill installs via Homebrew. On Linux/WSL it provides download instructions — you configure your terminal emulator manually.

### Platforms

| Platform | Status |
|----------|--------|
| macOS (Apple Silicon + Intel) | ✅ |
| Ubuntu / Debian | ✅ |
| Arch Linux | ✅ |
| Fedora / RHEL | ✅ |
| WSL2 | ✅ (font step manual) |

---

## After installation

### Key keymaps

| Key | Action |
|-----|--------|
| `<Space>` | Leader — opens which-key |
| `<Space>ff` | Find files |
| `<Space>fg` | Live grep |
| `<Space>e` | File explorer |
| `<Space>gg` | lazygit |
| `<Space>cm` | Mason — install LSP servers |
| `<Space>l` | Lazy plugin manager |
| `K` | Hover docs |

### Where to customize

| Path | Purpose |
|------|---------|
| `~/.config/nvim/lua/plugins/` | Add or override plugins |
| `~/.config/nvim/lua/config/options.lua` | Editor options |
| `~/.config/nvim/lua/config/keymaps.lua` | Custom keymaps |

### Resources

- [LazyVim docs](https://www.lazyvim.org)
- [LazyVim extras](https://www.lazyvim.org/extras) — language servers, tools, UI
- [LazyVim community](https://github.com/LazyVim/LazyVim/discussions)

---

## Repo structure

```
neovim-install/
├── setup-lazyvim/
│   └── SKILL.md        # The Claude Code skill
├── setup-skill.sh      # Registers the skill via symlink
├── README.md           # This file
└── LICENSE
```

The skill lives in `setup-lazyvim/SKILL.md`. The `setup-skill.sh` script symlinks `~/.claude/skills/setup-lazyvim` → the skill folder in this repo, so Claude Code discovers it as `/setup-lazyvim`.

---

## Contributing

The entire skill is `setup-lazyvim/SKILL.md`. To test a change locally:

```bash
# Edit the skill
vim setup-lazyvim/SKILL.md

# Re-run setup to refresh the symlink (no-op if already linked)
./setup-skill.sh

# Test in Claude Code
claude
# /setup-lazyvim
```

---

## License

MIT
