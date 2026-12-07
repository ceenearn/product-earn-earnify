# FayWork Workspace

This repository hosts app release assets and references the private FayWork source and backup repositories through Git submodules.

## Submodule Repositories

| Directory | Repository | Tracking branch |
| --- | --- | --- |
| `src/server` | `ceenearn/product-earn-earnify-panel` | `ceen` |
| `src/app` | `ceenearn/product-earn-earnify-app` | `ceen` |
| `backup` | `ceenearn/product-earn-earnify-backup` | `main` |

Submodules record repository URLs and exact commit IDs. Their contents remain in the private repositories. Cloning them requires a GitHub account with access to all three repositories and an SSH key configured for GitHub.

## Clone

```bash
git clone --recurse-submodules https://github.com/ceenearn/product-earn-earnify.git
```

For an existing clone, initialize or restore the source versions recorded by this repository:

```bash
git submodule update --init --recursive
```

## Update Submodule References

With clean submodule working trees, fetch the latest commits from their configured tracking branches:

```bash
git submodule update --remote src/server src/app backup
git add src/server src/app backup
git commit -m "chore: update submodule references"
```

Normal initialization uses the recorded commits, not the latest branch tips. When editing a submodule, switch to a working branch there, commit and push its changes to its own repository, then commit the updated reference in this repository.
