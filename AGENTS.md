# AGENTS.md

## Repository purpose

Personal dotfiles for user `gpapadok`. Three independent tool configs, plus coding-agent instructions:

- `nix/` — Nix flake: nix-darwin + home-manager (macOS), standalone home-manager (Linux), NixOS host module (conventions: `nix/AGENTS.md`)
- `nvim/` — Neovim config using `lazy.nvim` (conventions: `nvim/AGENTS.md`)
- `emacs/` — Emacs config using `straight.el` + `use-package` (conventions: `emacs/AGENTS.md`)
- `agents/AGENTS.md` — personal global agent instructions, linked to `~/AGENTS.md` (Claude Code loads it as an ancestor of every project under `~`).
- `agents/gp/` — the `gp` Claude Code plugin (skills in `agents/gp/skills/`, invoked as `gp:<skill>`; subagents in `agents/gp/agents/`, as `gp:<agent>`), linked to `~/.claude/skills/gp`, where Claude Code auto-loads it as `gp@skills-dir`.

`nix/modules/symlink.nix` creates those links (plus `~/.config/nvim`) as out-of-store symlinks: edits take effect immediately; only adding/removing a link needs a switch.

There is no build/test/lint tooling in this repo — it's declarative config consumed by external tools. "Validating" a change means applying it with the relevant tool (below) and checking it doesn't error.

## Applying

Apply on macOS with the `nds` alias. On Linux: `home-manager switch --flake .#gpapadok-linux` from `nix/` — the `hms` alias is bare `home-manager switch` (no `--flake`), so don't rely on it.
