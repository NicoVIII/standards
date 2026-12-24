[private]
default:
    @just --list

# Run every check
check: links

# Find relative links to a missing file or heading
links:
    git ls-files -z '*.md' | xargs -0 lychee --offline --include-fragments --no-progress
