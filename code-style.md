# Code style

Applies when writing or reviewing code — in any language.

## Rules

- **Reuse before writing, in this order:** an existing helper or pattern in the codebase, the standard library, a native platform feature, a dependency already installed. Only then write it, and keep it minimal.
- **A bug fix targets the root cause, not the reported symptom.** Check the other callers of the function being touched: one fix in the shared function beats a guard per caller.
- **An expected failure is never clamped, defaulted, or silently ignored.** It reaches the caller as an explicit error: the error value [`architecture.md`](architecture.md) asks for in code, an explicit error in an API.
- **In an API, a user-input error may stay untyped,** a message with a bad-request status. The client either prevents the request or handles the rejection in a way the user can act on.
- **Functions are small, composable, and single-purpose.** A comment that announces what the next block does is the trigger to extract that block as a named function, unless the block is a call or a few lines that already read as one step. Skip the extraction only where it would reduce clarity: a helper that needs many parameters threaded through, or a one-shot block that adds pure indirection.
- **A file reads like a book: every definition uses only what is defined above it** ([decision in the standards](docs/decisions/0007-a-file-builds-up-to-its-big-picture.md)). The big picture therefore comes last: start at the end to see how the pieces are wired together. Circular dependencies are the only exception.
- **A comment explains why, never what.** What a reader could infer from types and names is cut. Prose is warranted in four places: doc comments on public APIs, seams where the signature cannot express the contract, short orientation labels in a long function, above steps the extraction rule leaves inline, and one line at the top of a file whose last definition wires up the rest, saying what the file is for.
- **Naming follows the official guidelines of the language and its ecosystem,** even where that makes two repositories name the same thing differently. Where they leave a choice open, a repository makes it once and keeps to it.

## Language-specific

### TypeScript

- **In the core, a missing value is `undefined`, never `null`.** `null` appears only where an interface the code does not own requires it, and is converted at that boundary.
