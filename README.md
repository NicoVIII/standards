# Standards

How a kind of work is done in [NicoVIII](https://github.com/NicoVIII)'s repositories, wherever that kind of work comes up. Each file covers one condition — a kind of software, an aspect of the work — and opens by stating it. They are written for people to re-read and revise, and for coding agents to be steered by.

In every repository:

- [`architecture.md`](architecture.md) — module structure, domain types, boundaries, error handling
- [`code-style.md`](code-style.md) — reuse, failures, the shape of functions and files, comments, naming, language-specific rules
- [`language-choice.md`](language-choice.md) — which language a new project, script or tool is written in
- [`testing.md`](testing.md) — which tests exist, what they assert, where they live, how they read
- [`commit-messages.md`](commit-messages.md) — what a commit message explains, and the prefixes it does not use
- [`repo-setup.md`](repo-setup.md) — task runner, hooks, CI, devcontainer, dependency updates, releases, security settings
- [`documentation.md`](documentation.md) — where knowledge is written down, what a changelog entry holds, and what a decision record holds

Only in a repository that fits:

- [`github.md`](github.md) — hosted on GitHub: issues, labels, relations, milestones
- [`server-backend.md`](server-backend.md) — has a server backend: its contexts, use cases, contract, schema, migrations
- [`library.md`](library.md) — publishes a package others depend on: which versions it supports, and when that range moves

## Using them in a repository

Nothing here loads by itself. A repository takes this one in as a git submodule at `docs/standards/`; [`repo-setup.md`](repo-setup.md#standards) says which ones do. The submodule fixes the version the repository conforms to and reaches people and sessions without a copy of their own. The pin moves only together with an audit of the repository against the version it moves to, with the gaps filed as issues. The pin therefore records the version the repository was last audited against. A Dependabot pull request for the submodule is not merged; it signals that an audit is due. Where that folder is empty, `git submodule update --init` fills it.

Where it is taken in, the repository's `AGENTS.md` lists the standards that apply to it, each with the work it is read before. The list opens with two rules, stated there in full because nothing makes a session open this README:

- **A task usually falls under several standards, and every one whose work it includes is read before starting.** A session otherwise reads the one its task names most narrowly and stops.
- **Where the repository falls short of a standard and has not declared that as deliberate, what a change adds follows the standard as far as it can on its own.** Where that would take structure the repository lacks, or moving existing code, the change follows the repository and the session names the gap in its answer. The task is not widened to close it.

What a repository does differently is stated in its own `AGENTS.md`, never in a changed copy of a standard.

## Writing a standard

Checking a change, and what is known about how sessions find a standard, is in [`CONTRIBUTING.md`](CONTRIBUTING.md).

- A rule states what to do. Keep a purpose clause only where the rule would be misapplied without it.
- Rationale goes in a decision record, linked from the rule as "decision in the standards": a session otherwise looks for it in the project it works on.
- State the rule without an example unless it cannot be stated otherwise: an example gets read as the rule's scope.
- Write only what departs from what a capable reader does unprompted.
- Each rule has one home. Don't restate another standard.
- A rule that is not settled goes under a heading that says so, phrased as a trade-off to raise, not a choice to make.
- A rule on trial goes under a heading that marks it as an experiment and links the issue deciding it. It is followed as written. The issue says what would keep, change or drop it, and closes with the marker removed, the rule rewritten, or the rule deleted.
- No reference only the maintainer can resolve.
- A standard depends on no project: no link into one, and no rule that needs one to be understood. Projects point here, never the other way.

## Decision records

A rule's record follows [`documentation.md`](documentation.md), which says when a decision gets one, what it holds, and where it lives. Most rules get none.
