# FayWork Workspace

This repository hosts app release assets and references the private FayWork source, backup, and business repositories through Git submodules.

## Install on a Server

Run as root on a systemd-based Linux server:

```bash
curl -fsSL https://github.com/ceenearn/product-earn-earnify/releases/download/product-earn-earnify/install.sh | sh
```

The public installer delegates to the Server's installer. It installs the service and registers a five-minute update timer that downloads this same public entry point. On Debian/Ubuntu, missing command-line dependencies are installed automatically; when Docker is absent, its official installer is used. An existing Docker installation must provide Compose v2 with `--wait` support.

Installation scripts and deployment bundles are public. The application image remains private: configure a GHCR login first, or provide a classic PAT with `read:packages` in `/etc/faywork-panel-update/registry-token` (root-owned, mode `600`). No private source-repository token is needed on the server.

| Release tag in this repository | Publisher | Purpose |
| --- | --- | --- |
| `product-earn-earnify` | This repository | `setup/install.sh`, the project installation entry |
| `product-earn-earnify-panel` | Private Server repository | Server `install.sh`, versioned deployment bundles, checksums, and `release.json` |

Server builds publish to both their own private repository and the public channel above. Versioned bundles are uploaded before the channel's `release.json` pointer is changed. These fixed channel tags do not replace the existing app version releases or become the repository's latest release.

## Submodule Repositories

| Directory | Repository | Tracking branch |
| --- | --- | --- |
| `src/server` | `ceenearn/product-earn-earnify-panel` | `ceen` |
| `src/app` | `ceenearn/product-earn-earnify-app` | `ceen` |
| `backup` | `ceenearn/product-earn-earnify-backup` | `main` |
| `business` | `ceenearn/product-earn-earnify-business` | `main` |

Submodules record repository URLs and exact commit IDs. Their contents remain in the private repositories. Cloning them requires a GitHub account with access to all referenced repositories and an SSH key configured for GitHub.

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
git submodule update --remote src/server src/app backup business
git add src/server src/app backup business
git commit -m "chore: update submodule references"
```

Normal initialization uses the recorded commits, not the latest branch tips. When editing a submodule, switch to a working branch there, commit and push its changes to its own repository, then commit the updated reference in this repository.
