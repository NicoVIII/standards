---
status: accepted
date: 2026-12-20
---

# The version scheme follows who decides by the version

## Context and Problem Statement

My libraries follow SemVer: the version tells dependent code whether an upgrade is safe. An application usually has no dependent code, so SemVer's question has no obvious meaning there, and nothing said what its version numbers mean instead. The applications also differ: some are operated by others, some are played or used on a desktop, and some may be deployed continuously.

Which version scheme does an application use?

## Considered Options

- A scheme per audience: SemVer from the operator's view, a product version, or none
- SemVer for everything
- CalVer, such as `2026.12.0`
- A single counter

## Decision Outcome

Chosen option: a scheme per audience, because a version is only worth what its reader can decide from it. Whoever operates a service wants to know whether the upgrade needs work. Whoever plays a game wants to know how much is new. Where nobody chooses when to upgrade, there is nothing to decide.

SemVer for everything lost on games and desktop applications: with no interface to break, what counts as major would have to be made up each time.

CalVer shows how old a release is, but neither its size nor its risk. It also does not fit two other rules: a milestone is named after a version before its date is known, and branch protection tightens from version 1.0 on.

A single counter says which release is newer and nothing else.

### Consequences

- Good, because the operator of a service can tell from the number alone whether to read the migration guide.
- Good, because every scheme keeps the form `major.minor.patch`, which package managers such as Cargo require.
- Bad, because the same form means different things in different repositories, and the number does not show which.
- Bad, because the major version of a product is a judgement call.
- Bad, because an application that is both operated by others and used as a product fits two schemes. No such case has come up yet.
