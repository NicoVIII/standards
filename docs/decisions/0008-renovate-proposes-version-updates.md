---
status: accepted
date: 2026-12-25
---

# Renovate proposes version updates, Dependabot only those of devcontainer features

## Context and Problem Statement

Every tool version is pinned exactly, most of them in `devcontainer.json`. Dependabot was to keep all pins current, but in that file it updates only the reference to a feature, never the tool version passed to it. Those pins went stale and nothing reported it. Dependabot also does not support every package manager in use: Gleam is missing.

Renovate reads both. A trial in one repository showed that its hosted app updates a pinned tool, refreshes a Gleam lockfile, keeps majors apart and holds back versions younger than 7 days. It cannot refresh `devcontainer-lock.json`, so a feature it updated would stay at its locked version.

What proposes version updates?

## Considered Options

- Renovate for everything except devcontainer features
- Renovate only for what Dependabot cannot do
- Dependabot only, with each devcontainer feature released once per tool version
- A scheduled workflow of our own that compares pins with upstream releases

## Decision Outcome

Chosen option: Renovate for everything except devcontainer features, as the hosted app, with the rules in one shared preset. Dependabot keeps the features until Renovate can refresh their lockfile. It also keeps the security updates, which GitHub starts from its own alerts, and Renovate's are turned off so that there is one pull request per vulnerability.

Renovate only for what Dependabot cannot do would leave more with the tool GitHub ships. It lost because grouping, waiting time and schedule would then be kept in two formats for most ecosystems, and drift apart.

Dependabot only would work for features we publish ourselves, but not for anyone else's. Something would still have to watch the upstream releases to publish them.

A workflow of our own would rebuild what Renovate already does.

### Consequences

- Good, because a pinned tool version gets a pull request like any other dependency.
- Good, because a repository's `renovate.json` is one line, and a changed rule reaches every repository at once.
- Bad, because a mistake in the preset reaches every repository at once too.
- Bad, because a lockfile refresh ignores the 7 days. In the trial it brought in a release about half an hour old, and nothing in the pull request said so. Checking the dates is manual work.
- Bad, because a tool version without its comment is skipped silently.
- Bad, because a hosted app of a third party gets write access to the repositories.
- Bad, because two bots stay in use until Renovate can refresh the devcontainer lockfile.
- Not tested: whether turning Renovate's security updates off leaves exactly one pull request per vulnerability. No alert came up during the trial.
