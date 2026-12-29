---
name: clean-design
description: Use on every code task in any language, OO and procedural included — writing, refactoring, debugging, designing, reviewing — even when nobody said "functional" or "design".
---

# Clean design

## The goal

Reduce what a reader must hold in their head, so the code is clean and readable. Every technique
here is a means to that. One that costs more comprehension than it saves gets dropped.

## The test, at two scales

- **Function:** can I understand it from its signature and body alone, without knowing what ran
  before it, what is in another object's field, or what is in the database right now?
- **Module:** can I use it from its interface alone, without reading its insides?

## The trap: form without a change in behavior

```js
// Looks functional. Is not.
const totals = orders.map(o => {
  const rate = taxRates[o.region];   // reads ambient mutable state
  db.markProcessed(o.id);            // I/O in the middle of a map
  runningTotal += o.amount;          // mutates an outer binding
  return o.amount * (1 + rate);
});
```

The `map` is decoration: the effects still replay in order and are now harder to see. An interface
with one implementation and no dependency to invert is the same trap one scale up: the caller
still depends on everything that implementation does. Change what the code does first, then give it the form.

Syntax is sugar; observable behavior decides. A frozen record plus free functions is functional
code, and so is a class whose instances are immutable and whose methods are pure mappings over
their inputs. Abstraction,
polymorphism, dependency inversion and encapsulation are design tools, with or without classes.

## Where to stop

- Readability is the tiebreak.
- Back off when the "clean" version is meaningfully longer and no easier to read.
- No machinery from another paradigm without the compiler or tool that enforces its guarantee.
- A reviewer would need a term that appears nowhere else in the codebase: you reached for form.
- Don't crusade through existing code: improve the piece you touch.
- The codebase's conventions win over this skill.

## References

Declarative config without logic of its own (e.g. Nix, lazy.nvim specs, `use-package` forms):
open neither.

Otherwise, read before you start:

- Executable code, always: [references/functional-programming.md](references/functional-programming.md)
- Also [references/modular-design.md](references/modular-design.md) when the change has any of:
  a new file or module; another variant of an existing kind; a new import between modules; an
  interface, protocol or function type declaration.
- Design or review: both.
