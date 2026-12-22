# Library

Applies to a repository that publishes a package other projects depend on, when upgrading its toolchain, changing its target platforms or dependency versions, or cutting a release.

## Supported range

- **The toolchain and the supported range move separately.** The toolchain is what the repository builds with. The supported range is what a consumer needs to use the package: the platform and runtime versions it targets, the minimum version of each dependency it declares, and the language version of any sources it ships.
- **A toolchain upgrade leaves the supported range where it was.** Where the toolchain sets part of the range implicitly, the project pins that part explicitly.
- **The lower bound rises only when the version it names reaches end of life, or when the package needs something only a newer version has.** The commit that raises it names which, and for the second, what is needed.
- **Raising the lower bound is a breaking change,** released as one, with a changelog entry that names the new bound.

## Not settled — raise the trade-off, leave the call to the maintainer

- **Testing at the lower bound.** CI that builds and tests only with the current toolchain cannot notice the package starting to need more than it declares. Testing at the bound catches that, at the cost of a second target or a lowest-versions resolution the ecosystem may not support natively.
