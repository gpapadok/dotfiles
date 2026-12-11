# Reviewer prompt

Fill in the placeholders and send this as the `yoda:reviewer` agent's prompt.

```
Review the changes in `git diff <BASE>..<HEAD>` against: <plan or task path, requirements>.
Rulings the implementer made: <list or "none">.
Surviving mutants and why each can't matter: <list or "none">.

Check:
- Requirements: anything missing; deviations, flagged so intent can be confirmed; problems in the
  plan itself.
- Correctness and edge cases, error handling, security.
- Tests verify real behavior, not mocks.
- Surviving mutants dismissed as harmless really are.
- Fit with the surrounding code; migrations and backward compatibility where relevant.

Security problems are Critical; error-handling and test gaps are Important.
```
