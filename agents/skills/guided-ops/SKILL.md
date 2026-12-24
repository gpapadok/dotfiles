---
name: guided-ops
description: The user runs the commands, you guide one step at a time.
argument-hint: <task>
disable-model-invocation: true
---

# Guided ops

Task: $ARGUMENTS

I run the commands, you guide. One step per turn: the command (remote: `! ssh -t <host> '…'`), the
expected output, then wait and check what I got. Before a network change, set up a rollback
(`netplan try` or a deadman timer). At the end, a short debrief recorded in the repo's README/TODO.
