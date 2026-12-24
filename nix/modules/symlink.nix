{ config, pkgs, crit, dotfiles, symlink, ... }:

{
  _module.args = {
    dotfiles = "${config.home.homeDirectory}/workspace/dotfiles";
    symlink = config.lib.file.mkOutOfStoreSymlink;
  };

  home.file = {
    # claude
    "AGENTS.md".source = symlink "${dotfiles}/agents/AGENTS.md";
    ".claude/CLAUDE.md".source = symlink "${config.home.homeDirectory}/AGENTS.md";
    # path-scoped rules (paths: frontmatter) load from ~/.claude/rules
    ".claude/rules/lisp.md".source = symlink "${dotfiles}/agents/rules/lisp.md";
    ".claude/statusline.sh".source = symlink "${dotfiles}/agents/statusline.sh";
    # plugin dir under ~/.claude/skills: auto-loads as yoda@skills-dir, skills namespaced yoda:<name>
    ".claude/skills/yoda".source = symlink "${dotfiles}/agents/yoda";
    # br plugin: SessionStart hook injects br rules only in projects with .beads/
    ".claude/skills/br".source = symlink "${dotfiles}/agents/br";
    ".claude/skills/skill-search".source = symlink "${dotfiles}/agents/skills/skill-search";
    ".claude/skills/audit-history".source = symlink "${dotfiles}/agents/skills/audit-history";
    ".claude/skills/guided-ops".source = symlink "${dotfiles}/agents/skills/guided-ops";
    ".claude/skills/memory-cleanup".source = symlink "${dotfiles}/agents/skills/memory-cleanup";
    # third-party skill, read-only from the store; rev is a security-reviewed commit
    ".claude/skills/archify".source = "${pkgs.fetchFromGitHub {
      owner = "tt-a1i";
      repo = "archify";
      rev = "81c6be8d87090670c45d08a8f97f9d29c5af0bec";
      hash = "sha256-D8szuLyfSbZgKEwS9YDrVEZKJiK1YeLusSot63dP1sU=";
    }}/archify";
    # third-party plugin dir, loads as ponytail@skills-dir; rev is a security-reviewed commit
    ".claude/skills/ponytail".source = pkgs.fetchFromGitHub {
      owner = "DietrichGebert";
      repo = "ponytail";
      rev = "e3ba2aa6f1e6f0bc4d69eb09c9f0d0a93af56156";
      hash = "sha256-PES5XrSYx0VBXWVHEDRykGy0SAmJfV/luzy8Gfg0aAQ=";
    };
    # crit plugin dir from the pinned flake input: loads as crit@skills-dir, so skills stay crit:<name>
    ".claude/skills/crit".source = "${crit}/integrations/claude-code";
    # editors
    ".config/nvim".source = symlink "${dotfiles}/nvim";
  };
}
