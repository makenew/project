# Project conventions

- Read the relevant specs in `openspec/specs/` before changing behavior.
- Use `openspec/changes/` for proposals and `docs/` for public documentation.
- Run `openspec` directly for interactive work.
- Put shared development commands and tool versions in `mise.toml` and update
  `mise.lock` with `mise lock` when tools change.
- Run `mise run format` before `mise run lint`.
- Run `mise run test` and `mise run build` separately, as CI does.
- Check what the tasks run before reporting test or build coverage.
