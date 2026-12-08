## Test layout

Every development project keeps all project-owned test code, test scripts, test helpers, and fixtures under its own repository-root `test/` directory. Organize subdirectories by module, platform, or test type to prevent name and path collisions. Operational directories such as `setup/`, `docker/`, `tools/`, and production source directories must not contain test implementations.

Apply this separately to the workspace, `src/app`, `src/server`, and `business`; each submodule's repository root is its project root. Test runner configuration may stay where its tool requires, but must reference the root `test/` tree. When relocating tests, update all imports, fixtures, runner configuration, commands, documentation, and CI paths, then run the affected tests and check for stale references. Keep test assets out of production installation and release bundles. Existing misplaced tests are migration debt, not a precedent for new tests.

## Backup archive

`backup/` is an archival submodule, not a development project. Development and test-layout rules do not apply to it. Preserve its archived contents unless the user requests backup maintenance; do not add development scaffolding or agent rule files there.

## Agent skills

### Issue tracker

Use this repository's GitHub Issues. Before issue operations, read `docs/agents/issue-tracker.md`.

### Triage labels

Use the five canonical triage labels. Before triaging, read `docs/agents/triage-labels.md`.

### Domain docs

Use a single-context layout. Before exploring the domain, read `docs/agents/domain.md`.
