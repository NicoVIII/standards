# Architecture

Applies when designing, changing, or reviewing module structure, domain types, boundaries, or error handling — in any language, at any project size.

## Rules

- **Functional core, imperative shell, at every scale.** Domain logic is pure and immutable. IO, network, persistence, clock, and randomness sit in a thin shell at the boundary, which orchestrates and holds no domain rules.
- **Organise by feature slice, never by layer.** The core/shell split sits inside each slice.
- **Make illegal states unrepresentable.** Use sum types wherever a boolean flag, an optional field, or a string would encode an invariant the type system can hold.
- **Parse, don't validate.** Check once at the boundary into a type that is correct by construction. Nothing downstream validates again.
- **A constructor that changes the value it is given says so in its name.** The plain constructor keeps the value or rejects it with an error value. `parse` may also normalise how raw input is written, but not replace what it says. Adjusting is only for input the domain accepts, never a way around rejecting an invalid one.
- **Enforce each invariant on the narrowest type whose own data decides it and that it holds for wherever the type is used.** An invariant that holds only in one context belongs to the type that models that context.
- **Newtypes over primitives and general-purpose library types for domain values**, opaque where the language allows. A comment that keeps explaining how to read a value is the sign that a type is missing.
- **Errors are values.** Expected failures are result types, propagated and never unwrapped and rethrown. Exceptions are for what the program cannot continue from. Where a dependency throws, map it to a value once, at that boundary.
- **A dependency's own type safety gates adopting it.** A loosely typed one is wrapped in a typed adapter in the shell.
- **Never hand-roll what is large, security-sensitive, or solved correctly once**: cryptography, parsers, date and time, serialisation.
- **Tactical DDD lives in types and names, not in ceremony.** Value objects are the newtypes, aggregate invariants are the unrepresentable states, and the ubiquitous language is naming: domain terms in code match the domain's vocabulary.
- **Types stay readable.** Where an invariant can only be encoded in types nobody can read, take the simpler design.
- **Don't propose layered architecture, service locators, or anaemic models with mappers as improvements.**

## When rules conflict

1. Correctness and readability, equal at the top.
2. Safety over velocity.
3. Safety over ecosystem convenience: a gap means writing it or picking a safer primitive.

## Not settled — raise the trade-off, leave the call to the maintainer

- **Hexagonal structure outside a server backend.** Functional core / imperative shell without ports is the default there. Ports and dependency inversion, and with them strategic DDD and CQRS, enter only once a slice has earned them. Name the cost in eventual consistency and a second model before reaching for the latter two.
