# Modular design

## Placement

- **Hide a decision.** Each module keeps to itself one decision that is likely to change. Prefer a
  small interface over a lot of behavior.
- **Together what changes together:** by feature or decision, not by technical layer.
- A new dependency that has to reach into a module's internals means the code is in the wrong
  place.

## Who owns an interface

Passing a function or a value as a parameter is the default. An interface type declared between
modules belongs to the module that calls it, so an inner module never imports an outer one. This
is about where the type is declared, not about injecting dependencies. You mainly need it when:

- the core has to perform an effect in the middle of a decision, or
- a lower module has to call back into a higher one (plugins, event handlers, breaking an import
  cycle).

## Polymorphism or ADT + match

- New variants arrive often → open dispatch (polymorphism, or a map from key to function).
- New operations arrive often on a closed set → ADT + exhaustive match.
- No evidence either way → ADT + match.
- No compiler check for exhaustiveness → a default case that throws.

## Encapsulation

It protects an invariant: exactly one place can break it, usually the total constructor and the
module around it.

## Where to stop

- Add an interface only if a second production implementation **already** exists, or the
  dependency would otherwise point from an inner module to an outer one. A test fake is not a
  second implementation.
- A getter and setter per field is not encapsulation.
- No layer that only forwards calls.
