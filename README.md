# FayWork Workspace

This repository hosts app release assets and references the private FayWork source repositories through Git submodules.

## Source Repositories

| Directory | Repository | Tracking branch |
| --- | --- | --- |
| `src/server` | `ceenearn/product-earn-earnify-panel` | `ceen` |
| `src/app` | `ceenearn/product-earn-earnify-app` | `ceen` |

Submodules record repository URLs and exact commit IDs. Their source code remains in the private repositories. Cloning them requires a GitHub account with access to both repositories and an SSH key configured for GitHub.

## Clone

```bash
git clone --recurse-submodules https://github.com/ceenearn/product-earn-earnify.git
```

For an existing clone, initialize or restore the source versions recorded by this repository:

```bash
git submodule update --init --recursive
```

## Update Source References

With clean submodule working trees, fetch the latest commits from their configured `ceen` branches:

```bash
git submodule update --remote src/server src/app
git add src/server src/app
git commit -m "chore: update source references"
```

Normal initialization uses the recorded commits, not the latest branch tips. When editing a submodule, switch to a working branch there, commit and push its changes to its own repository, then commit the updated reference in this repository.
