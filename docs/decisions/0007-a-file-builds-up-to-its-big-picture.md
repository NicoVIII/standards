---
status: accepted
date: 2026-12-24
---

# A file builds up to its big picture

## Context and Problem Statement

Every definition in a file uses only what is defined above it. The rule comes from F#, where the compiler demands that order within a file and between files, and I took it over for every language without recording why.

It was questioned in a Rust repository, in files where one function at the end wires up everything above it, such as a plugin. Read from the top, such a file shows its building blocks before it shows what they are for.

In which order do the definitions of a file stand?

## Considered Options

- Building blocks first: each definition above what uses it, in every file
- Big picture first: each definition above what it uses, in every file
- Chosen by the file: the entry point first where a file exists for one item, building blocks first where it holds several equal ones

## Decision Outcome

Chosen option: building blocks first, in every file, because such a file reads like a book. What stands above a definition is all of the file a reader needs to understand it, so a concept forms step by step and carries the more complex code further down. Whoever wants the big picture first starts at the end of the file.

A file whose last definition wires up the rest opens with one line that says what the file is for. That answers the question raised in the Rust repository without giving up the order.

Big picture first also lets a reader look in one direction only, but every definition then rests on names not explained yet. It fits a file with one entry point and loses most in a file of domain types and their functions, where there is no single place to start.

Choosing by the file suits each kind of file best on its own. It lost because a reader would have to recognise the kind of file before knowing where to look, and a file could change its order as it grows.

The decision rests on my experience with this order in most of my codebases, against one repository where it irritated. The orders were not compared side by side on the same files.

### Consequences

- Good, because one rule holds in every file and language, including F#, where the compiler leaves no choice.
- Good, because a reader always knows where to look: up for what a definition uses, to the end for how it all fits together.
- Bad, because a reader who starts at the top of a wiring file still meets the building blocks before their use. The opening line says what they are for, not how they are composed.
- Bad, because contributors used to seeing the entry point first have to learn the order.
- Bad, because the opening line can go stale, and no check notices.
