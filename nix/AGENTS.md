# Nix

- Entry point: `nix/flake.nix` — see it for the outputs and each output's module list.
- System-level macOS settings (nix daemon, GC) live in `darwin.nix`, not in the home-manager modules. Git config lives in `git.nix`, tmux inline in `default.nix`; there is no standalone `.gitconfig` or `tmux.conf`.
- Adding a machine means a new flake output with its own module list, not editing an existing one.
- Flakes only see git-tracked files: a new module must be `git add`ed before a switch can find it, even for an uncommitted local change.
