# Language choice

Applies when starting a new project, script or tool, when adding a language to a repository, and when auditing the languages a repository's scripts and tools are written in.

## Rules

- **Safety comes from the compiler first, a linter second, tests last.** A language whose compiler enforces its types ranks above one where a separate checker does.
- **New code is written in a strongly typed language whose toolchain is already where the code runs.** A toolchain counts only once the repository pins it, in its devcontainer or through a package manager; one that merely happens to be installed on a CI runner or a machine does not. Where code runs is the environment that executes it, a CI job or a devcontainer: a toolchain pinned for another part of the repository is not there.
- **Where no such toolchain is there: TypeScript with `strict` checking, or Go for a script that mostly runs other programs.** Python with a strict type checker ranks below both.
- **Bash only for a straight sequence of commands,** with no branching and no data handling. A guard that skips one command or stops the script is not branching.
- **A script or tool already in the repository is rewritten where a higher-ranked toolchain is already where it runs.** A repository's own scripts are no reason to write the next one lower in the ranking.
- **A script or tool that runs on a toolchain the repository does not pin is treated as new code:** the toolchain it gets pinned is the one the rules above choose, and it is rewritten where that differs from its own.
- **A project's main language, once chosen, is not revisited by this ranking.**
