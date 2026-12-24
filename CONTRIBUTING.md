# Contributing

What changing a standard takes beyond writing it. How a rule is written is in [README § Writing a standard](README.md#writing-a-standard). The reasons behind each rule are in its commit message, and in `docs/decisions/` where one earned a record.

## Setup

Open the repository in its devcontainer, which brings the tools and installs the pre-commit hook. Outside it, install the versions pinned in `.devcontainer/devcontainer.json` and run `lefthook install`.

## Checking a change

`just check` fails on a relative link to a missing file or heading. The pre-commit hook and CI run it too. It does not see a link into this repository from another one, such as a skill that names a section here, nor an anchor that is wrong only in its case.

What a rule does is checked by watching sessions use it: a change to a standard, to an index line naming one, or to a skill that points at one. No tool can check that.

- **Run fresh headless sessions on a weaker model, each in a throwaway clone of another repository, with a task that names no standard.** Then read each transcript for what it opened. The closing comment of [#8](https://github.com/NicoVIII/standards/issues/8) has the commands. Those of [#2](https://github.com/NicoVIII/standards/issues/2), [#3](https://github.com/NicoVIII/standards/issues/3) and [#5](https://github.com/NicoVIII/standards/issues/5) have more results.
- **Run a baseline on the same task first.** One run proves little: a baseline once opened no standard at all.
- **Sessions read standards with `cat`,** often as `cd …/standards && cat a.md b.md`, so a filter for full paths misses them.
- **Headless mode denies most shell commands.** Judge what was read and drafted, not whether the task finished.
- **Allow reading the standards explicitly, and keep the clones outside `~/.claude`.** Otherwise the reads are denied and the run looks like a session that ignored the standard.
- **Deny issue writes explicitly** before a run that might file one.
- **In a repository that does not conform yet, a session may follow the repository and name the gap** ([README § Using them in a repository](README.md#using-them-in-a-repository)). That is the rule working, not a standard ignored.

## How a session meets a standard

- **It reads the standard its task names most narrowly, and may stop there.** The index line and the standard's opening condition decide whether it opens one at all, so a condition names every kind of work it covers: writing and changing, not only designing.
- **A skill outranks the index.** A session running a skill opens only the standards the skill names, so a new standard that overlaps a skill needs that skill edited too.
- **This `AGENTS.md` reaches a project session only through the `Read` tool.** A standard read with `cat` does not bring it along, so the read-only rule cannot be relied on to load.

## Where a rule goes

- **The schema and migration rules sit in `server-backend.md`** because only backends have had databases so far. The day a project without a backend gets a database, they become a standard of their own.
- **A language-specific rule goes under its language in `code-style.md`.** With its third rule, a language moves to a standard of its own, and the others stay. Only a choice the language's official guidelines leave open gets a rule.
- **Rules are harvested from practice that held:** tcg-card-collector's `AGENTS.md` files, `.claude/skills/` and `docs/decisions/`, and the other repositories under [NicoVIII](https://github.com/NicoVIII?tab=repositories).

## Landing a change

- **The maintainer merges to `main`; anyone else opens a pull request.**
- **A project picks a change up by moving its pin** ([README § Using them in a repository](README.md#using-them-in-a-repository)). Nothing reaches it before.
