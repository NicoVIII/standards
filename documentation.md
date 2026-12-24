# Documentation

Applies when deciding where a piece of knowledge gets written down, when writing or reviewing a README, a `CONTRIBUTING.md`, an `AGENTS.md`, a changelog entry, a decision record, or developer docs, and when checking docs against the code.

## Entry points

- **A repository has three entry points, one per reader:** `README.md` for whoever uses it, `CONTRIBUTING.md` for whoever changes it, `AGENTS.md` for an agent working in it.
- **An entry point holds what its reader needs first and links to the rest.** Every other doc is reachable from one of them, directly or through an overview page it links to.
- **`README.md`:** what it is, and how to install, run, and operate it, for a reader who has never seen the code. Working on it is one link to `CONTRIBUTING.md`.
- **A README opens with one sentence that says what the repository is or does for someone who has never seen it.** It starts with neither "This project" nor "This repository".
- **`CONTRIBUTING.md`:** setup, the checks, and how a change lands, for a contributor who is not the maintainer. A workflow the maintainer follows in every repository stays out. It is owed wherever there is a setup step or a check to run. Rationale, diagrams, and reference go to `docs/dev/`, which exists once there is something to put there.
- **Agent instructions live in `AGENTS.md`, at the directory level they apply to.** No `CLAUDE.md` sits beside it.
- **`AGENTS.md` is loaded every session, so it holds only what an agent would get wrong.** A rule earns its line if working in that directory without it would likely do damage and no check enforces it. The file is owed once one rule does. It keeps one sentence of why and links to the rest, and its links say when to read the target. It repeats nothing from `CONTRIBUTING.md`.
- **A rule that a check enforces shrinks to naming the check.**

## README badges — experiment ([#10](https://github.com/NicoVIII/standards/issues/10))

- **Only a public library published to a language's package registry, or a public released application, carries badges.** Every other repository carries none.
- **A library carries the registry version of each package it publishes.** In a repository of several packages, each package's own README carries its badge, because that is the README the registry renders. The root README may list them all.
- **A released application carries its latest GitHub release and that release's date.**
- **No badge for CI status, licence or last commit.** The repository page already shows each of them beside the README. CI status also serves contributors, not users.
- **Badges come from shields.io in `flat-square` style. They sit directly under the title, and each links to what it reports.**

## Where knowledge lives

- **One home per fact.** Every other place that needs it links there or, where a link will not do, carries a copy generated from that home, and the check suite fails when the copy is stale. Nothing restates the fact at full length by hand.
- **A decision goes in a decision record** when it had real alternatives and is expensive to reverse or likely to be questioned again. A convention nobody contested gets none.
- **Goals and non-goals live in `docs/vision.md`.** A repository without one states them in its README.
- **The why of one change goes in its commit message.**

## Changelog

- **`CHANGELOG.md` follows [Keep a Changelog](https://keepachangelog.com/) and opens with an `Unreleased` section.** A user-visible change adds its line there in the same commit. Internals, refactors, and dependency bumps add none, except a bump that raises a library's lower bound on a platform or a dependency ([`library.md`](library.md#supported-range)).
- **A changelog entry is written by hand, for the people who use what is released:** what changed for them, not how it was done. It is never generated from commit messages.
- **A release with a breaking change that its users have to act on carries a migration guide in its changelog section:** the steps from the previous version, in the order they are taken.

## Decision records

- **Records live in `docs/decisions/NNNN-title-with-dashes.md`, in one sequence per repository** ([decision in the standards](docs/decisions/0002-one-decision-log-per-repository.md)). A part released on its own, with its own version and changelog, keeps its own.
- **A record follows MADR's minimal template,** with the `status` and `date` front matter of the full one.
- **An accepted record is never edited,** except to set the status that links the record superseding it. A changed mind gets a new record.
- **The context is written for a reader who was not there.**
- **Every option listed could have won,** and each says why it lost.
- **The decision is stated as a rule someone can follow.**
- **The consequences include the bad ones.**
- **A record written after the fact carries the date of the decision and says it was backfilled.**
- **A record is read when its area is touched, never loaded as a standing instruction.** The `AGENTS.md` of the part it governs states the current rule and links to it.
- **A settled decision is not reargued in review.** Disagreement is a proposed record that supersedes it.

## Diagrams

- **Draw a diagram where the reader has to hold a structure in their head: a flow, a sequence, states and their transitions, or how parts connect.** A list or a table stays text.
- **A diagram is Mermaid in a fenced code block,** never ASCII art or a binary image, so it diffs and is reviewed like text. Where docs are built into a site, the first diagram also turns on the site's Mermaid rendering and checks that it renders.
- **The text stays complete without the diagram.** The diagram shows what the prose says, so a reader who cannot see it loses nothing.
- **Every diagram sets `accTitle` and `accDescr`,** the alternative text a screen reader announces.
- **Labels carry the meaning, never color alone, and a diagram sets no colors of its own.** The renderer's theme decides, so it reads in light and dark mode.
- **One diagram shows one thing.** Past about a dozen nodes it is split.

## Checking docs against the code

- **A claim counts as checked once it was looked up:** the path exists, the command ran, the code does what the text says.
- **A setup or run instruction that fails is a defect, not a nit.**
- **Every node and edge of a diagram is a claim,** checked like a sentence of the text.
- **A record's context and decision are history and never drift.** Its consequences do, wherever they state an obligation that still holds.

## Not settled — raise the trade-off, leave the call to the maintainer

- **Where user docs beyond the README live:** in `docs/` itself, or in a folder of their own beside `docs/dev/`.
