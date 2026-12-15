# br (beads) rules

- Creating a bead includes committing `.beads/`. Don't ask first.
- `br` writes to the `.beads/` of the main checkout, not the worktree. Commit it there.
- Close a bead in the commit that implements it, not in a separate commit. One bead, one commit.
