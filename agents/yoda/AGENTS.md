# yoda plugin

A skill references only skills of a lower layer. A skill's layer is what its `SKILL.md` references:

1. **Leaf** — references no `yoda:` skill (a `yoda:` agent such as `reviewer` is fine).
2. **Composite** — references leaves only.
3. **Workflow** — `workflow-*`: references leaves and composites.
4. **Router** — `workflow`: references the workflows, and the leaves and composites its shared
   steps use.

A leaf never mentions an orchestrator and never calls another leaf; composites and workflows do
the sequencing. Code two skills share becomes a leaf, not a file one skill reads from another.

A skill's `references/` belongs to it alone and names no `yoda:` skill
(`grep -r 'yoda:' skills/*/references` prints nothing).

Check: `grep -o 'yoda:[a-z-]*' skills/*/SKILL.md | sort -u` lists each skill's references; a
reference to a skill of the same or a higher layer is a violation (a skill with no output lines is
a leaf).

`workflow-*` descriptions only say the router chooses them: the router is the one trigger.

Diagram of the references: [ARCHITECTURE.md](ARCHITECTURE.md).
