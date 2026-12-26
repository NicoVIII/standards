# Repository setup

Applies when creating a repository or changing its tooling: task runner, hooks, CI, devcontainer, dependency updates, releases, branch protection, security settings, enabled features, licence, description.

## One gate

- **Once a repository has a check, `just` is the task runner, and `just check` runs every check it has.**
- **Every programming language in the repository has a formatter, and a linter where a good one exists.** `just check` runs both and fails on unformatted code.
- **Markdown and data or configuration formats, such as TOML, YAML and JSON, are formatted only where a formatter the repository already has covers them.**
- **A rule in these standards that the linter can check is turned on there.**
- **Hooks and CI call `just` recipes and nothing else.** A new check is added to the `justfile`, never to a workflow or to the hook configuration.
- **lefthook runs the pre-commit hook.** It runs only the checks the staged paths need, so a commit that touches no code stays instant.

## Standards

- **Every repository that holds code and is not archived takes in the standards as a submodule at `docs/standards/`** ([how](README.md#using-them-in-a-repository)).

## Toolchain

- **Every tool version is stated in exactly one place.** A tool that one of the repository's package managers installs is pinned through that manager. Every other tool is pinned in `devcontainer.json`, to the exact patch version.
- **CI takes its tool versions from those same places.** No workflow states a version of its own, except where an action runs its tool at a version only its own input can set: the workflow states it once, with a comment saying why.
- **Native CI reads the versions in `devcontainer.json` with the `NicoVIII/actions/read-versions` action,** never with a step of its own.
- **By default CI runs natively** ([decision in the standards](docs/decisions/0005-ci-runs-natively-by-default.md)), and a further job runs `just check` inside the devcontainer whenever `.devcontainer/` changes and once a week. That job is what verifies a devcontainer update.
- **Where a native install would be hand-rolled, all of CI runs `just check` inside the devcontainer instead.**
- **A tool pinned in `devcontainer.json` comes in as a feature,** from the first source that has it: the official features, the tool's own maintainers, `ghcr.io/nicoviii/devcontainer-features`, devcontainers-extra, and only then an unknown third party or a manual install.
- **A language runtime may come from the base image instead,** where its official image is tagged with the exact version.
- **A tool version in `devcontainer.json` carries a `// renovate: datasource=… depName=…` comment directly above it.** Without one it gets no updates, and nothing reports that. Only the base image and the official `node`, `go`, `python` and `ruby` features need none.
- **`devcontainer-lock.json` is tracked,** and refreshed in the commit that changes a feature.

## Dependency updates

- **Renovate, run as its hosted app, updates every ecosystem the repository has except devcontainer features** ([decision in the standards](docs/decisions/0008-renovate-proposes-version-updates.md)). `renovate.json` extends the preset [`NicoVIII/renovate-config`](https://github.com/NicoVIII/renovate-config), which sets the schedule, the groups and the waiting time below. Beside that it holds only what is particular to the repository.
- **Dependabot updates devcontainer features,** and `dependabot.yml` lists no other ecosystem.
- **Each ecosystem groups its minor and patch updates.** Majors stay ungrouped, one pull request each. Weekly, submodules monthly.
- **Packages that only work at matching versions get a group of their own,** majors included.
- **Every ecosystem waits 7 days before proposing a version** (in `dependabot.yml`: `cooldown` with `default-days: 7`), so that a compromised release has time to be noticed.
- **A lockfile refresh does not wait, so its release dates are checked by hand.** It is merged once every version it brings in is 7 days old. The bot can update the pull request in the meantime, so the check is made on the diff that is merged. An update of a devcontainer feature is such a refresh too: it brings in the newest version of every other feature in `devcontainer-lock.json` that its reference allows.
- **Dependabot alerts and security updates are enabled,** so that the fix for a known vulnerability skips the cooldown.
- **A bump lands on green CI only where the test suite exercises what was bumped.** Anything else is verified by hand first.
- **A pull request that widens a version range is green for the new version only if the lockfile moved to it.** Otherwise CI tested the old one.

## Workflows

- **A workflow declares the least `permissions` it needs.**
- **An action is referenced by its full commit SHA, with its version in a trailing comment.** A tag can be moved to other code.
- **A job that pull requests trigger holds no write permission.** What publishes runs in a job of its own, on pushes to the default branch or of a release tag only.

## Releases

- **Who decides by the version picks its scheme** ([decision in the standards](docs/decisions/0006-version-scheme-follows-the-audience.md)):
  - **A library follows SemVer.**
  - **An application that others operate follows SemVer from the operator's view.** Major means an upgrade needs a step beyond the usual one. A new feature or a reworked interface is minor.
  - **A game or a desktop application carries a product version,** `major.minor.patch`. Major marks a stage in the product's life, minor brings content or features, patch only fixes. 1.0 is the first version its maintainer considers complete.
  - **What is deployed continuously, with nobody choosing when to upgrade, carries no version:** the commit identifies it.
- **A format that outlives one release, such as a save file, carries a version number of its own.** The release version never says whether old data still loads.
- **The version is declared in exactly one file.**
- **A release is a tag, pushed only on the maintainer's explicit go-ahead for that version,** never by automation. CI checks the tag against the declared version and the changelog section, publishes, and writes the release notes from that section.

## Default branch

- **A public repository blocks force pushes to its default branch and its deletion,** whatever its version, with a ruleset and no bypass actors.
- **From version 1.0 on, that ruleset also requires pull requests,** with the CI job that runs `just check` as a required status check on an up-to-date branch.
- **No approval is required while the maintainer works alone.** An approval only a bypass can satisfy records a review that never happened.
- **The required job's name stays stable across tool versions.** A name built from matrix values renames the check on every toolchain bump, and pull requests then wait on a check that no longer runs.
- **Merged branches are deleted automatically.**

## Features

- **Discussions, the wiki and Projects are off unless the repository uses them.** Discussions count as used once a doc sends people to them.
- **Anyone can open an issue, until outsiders misuse issues.** Then issue creation is limited to contributors.

## Security

- **A public repository has private vulnerability reporting, secret scanning and push protection enabled.**
- **Its security policy is the shared `SECURITY.md` of [`NicoVIII/.github`](https://github.com/NicoVIII/.github),** which GitHub shows for every repository without one of its own. A repository carries its own only where its policy departs from the shared one.
- **A security policy says that one person maintains the repository, that reports go through private vulnerability reporting, and what response to expect.** It promises no more than one person keeps.

## Description

- **Every repository has a GitHub description: the README's opening sentence, cut to one line.**
- **An experiment or a repository no longer maintained says so in its description.**
- **A repository with a site or published docs links it in the website field.**

## Licence

- **A public repository carries the MIT licence.**

## Not settled — raise the trade-off, leave the call to the maintainer

- **Where a project's own skills live:** `.claude/skills/`, or `.agents/skills/` with a symlink from it.
