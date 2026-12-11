# Repository setup

Applies when creating a repository or changing its tooling: task runner, hooks, CI, devcontainer, dependency updates, releases, branch protection, licence.

## One gate

- **`just` is the task runner, and `just check` runs every check the repository has.**
- **Hooks and CI call `just` recipes and nothing else.** A new check is added to the `justfile`, never to a workflow or to the hook configuration.
- **lefthook runs the pre-commit hook.** It runs only the checks the staged paths need, so a commit that touches no code stays instant.

## Toolchain

- **The devcontainer is the toolchain definition.** Every tool version is pinned in `devcontainer.json`, to the exact patch version, and nowhere else.
- **CI takes its tool versions from `devcontainer.json`.** No workflow states a version of its own.
- **By default CI runs natively** ([decision](docs/decisions/0005-ci-runs-natively-by-default.md)), and a further job runs `just check` inside the devcontainer whenever `.devcontainer/` changes and once a week. That job is what verifies a devcontainer update.
- **Where a native install would be hand-rolled, all of CI runs `just check` inside the devcontainer instead.**
- **A tool comes in as a devcontainer feature,** from the first source that has it: the official features, the tool's own maintainers, `ghcr.io/nicoviii/devcontainer-features`, devcontainers-extra, and only then an unknown third party or a manual install.
- **`devcontainer-lock.json` is tracked,** and refreshed in the commit that changes a feature.

## Dependency updates

- **Dependabot watches every ecosystem the repository has,** its GitHub Actions and its devcontainer features included.
- **Each ecosystem gets two groups:** minor and patch updates together, major updates apart. Weekly.
- **A bump lands on green CI only where the test suite exercises what was bumped.** Anything else is verified by hand first.

## Workflows

- **A workflow declares the least `permissions` it needs.**
- **A job that pull requests trigger holds no write permission.** What publishes runs in a job of its own, on pushes to the default branch or of a release tag only.

## Agent instructions

- **Agent instructions live in `AGENTS.md`, at the directory level they apply to.** No `CLAUDE.md` sits beside it.

## Releases

- **`CHANGELOG.md` follows [Keep a Changelog](https://keepachangelog.com/) and opens with an `Unreleased` section.** A user-visible change adds its line there in the same commit. Internals, refactors, and dependency bumps add none, except a bump that raises a library's [supported range](library.md#supported-range).
- **A changelog entry is written by hand, for the people who use what is released:** what changed for them, not how it was done. It is never generated from commit messages.
- **A release with a breaking change that its users have to act on carries a migration guide in its changelog section:** the steps from the previous version, in the order they are taken.
- **The version is declared in exactly one file.**
- **A release is a tag, pushed by hand.** CI checks the tag against the declared version and the changelog section, publishes, and writes the release notes from that section.

## Default branch

- **A public repository protects its default branch from version 1.0 on,** with a ruleset and no bypass actors: changes arrive by pull request, force pushes and deletion are blocked, and the CI job that runs `just check` is a required status check on an up-to-date branch.
- **No approval is required while the maintainer works alone.** An approval only a bypass can satisfy records a review that never happened.
- **The required job's name stays stable across tool versions.** A name built from matrix values renames the check on every toolchain bump, and pull requests then wait on a check that no longer runs.
- **Merged branches are deleted automatically.**

## Licence

- **A public repository carries the MIT licence.**

## Not settled — raise the trade-off, leave the call to the maintainer

- **Pinning actions to commit SHAs** instead of tags. Dependabot maintains either.
- **Where a project's own skills live:** `.claude/skills/`, or `.agents/skills/` with a symlink from it.
