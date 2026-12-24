# Testing

Applies when writing, placing, or reviewing tests, deciding whether a change needs one, or verifying by hand that a change works — in any language.

## What a test asserts

- **Behaviour through an interface: the return value and the resulting state.** Never the order of calls, whether a collaborator was called, or private state.
- **An assertion that only shows the code ran, or only checks a shape, counts as a missing test.**
- **Never test what the types guarantee.** Types own shape, illegal states, and exhaustiveness. Tests own behaviour and the boundaries types cannot see.
- **Replace a dependency with a working in-memory implementation, and assert on its resulting state.** No mocks, no spies.
- **A test that breaks under a behaviour-preserving refactor is deleted and rewritten, not patched.**

## Which tests exist

- **Some tests are owed and the rest are earned.** Owed tests together cover the whole behaviour. A unit test is earned by logic complex enough to need fast feedback, and a thin wrapper never earns one.
- **Owed for a hexagonal slice:** its behaviour driven through its driving port, below the transport, with its driven ports faked; each mapping between the transport and the core, as the pure function it is; each driven adapter against the real thing or a throwaway instance of it.
- **Owed for a program that is mostly shell:** the built program driven against a throwaway root, in place of tests for its layers.
- **Glue that only wires tested pieces together gets no test of its own.**
- **Property-based by default for pure domain logic.** Example-based for known cases and regressions.
- **A fixed bug is owed a test that reproduces it, at the lowest level that can express it,** written before the fix or with it. Where no existing level can express it, name that as an accepted gap and never skip it silently.
- **Coverage is judged, never measured.** No percentage serves as a target or as a verdict.

## Where tests live

- **Owed tests are grouped by what they cover, unit tests by where their subject lives** ([decision in the standards](docs/decisions/0001-two-axis-test-layout.md)).
- **A unit test is findable from its subject by path:** beside it where the toolchain allows, at the mirrored path otherwise.
- **An empty directory for an owed test stays, as a marker of the debt.** A directory for unit tests is never created ahead of its first test.
- **Builders and setup helpers live beside the tests that use them,** and move to a shared test-support location once a second group of tests needs them.
- **Selective runs go on tags, never into directory names.**

## How a test reads

- Mark arrange, act, and assert.
- **The body shows everything the outcome depends on, and nothing else.** A value the assertion relies on is set in the test, even where it equals a helper's default.
- **Test data comes from builders.** Called bare, a builder returns a valid object with sensible defaults. The test sets the properties it is about, by name, and no others.
- **Bootstrapping lives in shared helpers,** so a changed constructor or startup sequence is fixed in one place, not in every test.
- **Helpers are named in the domain's terms, not by their mechanics.** One that needs flags to serve its callers is split.
- **Share the code that builds state, never the state.** Each test gets a fresh instance. Only expensive infrastructure is shared, and what one test leaves in it never reaches another.
- **Setup that runs implicitly, such as a before-each hook or a base class, is for infrastructure only.** The facts of the case are arranged in the body.

## Verifying by hand

- **Verified means the behaviour was observed through a real interface and the persisted state was inspected.** A status code or a log line alone is not evidence.
- **Anything that mutates state runs against a scratch copy,** never the instance that holds real data.
- **Every verdict states what was not covered.**
- **Scripts written to drive a verification are thrown away.** They are not committed as tests and not wired into CI.

## Not settled — raise the trade-off, leave the call to the maintainer

- **What is owed where a core has no ports** — a web frontend, a library, a command-line program with logic of its own. Only earned tests are decided there, so nothing says which tests cover the whole behaviour.
- **Proving a fake matches the real adapter.** Owed tests trust the fake, adapter tests exercise the real thing, and nothing proves the two agree. A suite run against both closes that gap at real cost.
- **Tests through the real transport, end to end.** Not added unless the maintainer asks; thin when they are.
- **Pinning the calls made to an external program.** A stub that answers only the calls a scenario lists makes a changed flag fail, which is the point of it, and is also an assertion on a call. Whether the boundary to a program the project does not own is where that rule stops is open.
