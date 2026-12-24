# Project conventions

## OpenSpec

- Before changing intended behavior, read the relevant public documentation in `docs/` and current specs in `openspec/specs/`.
- Scope each proposal in `openspec/changes/` to one independently deliverable change.
  Write testable requirements and scenarios before implementation.
  Archive the change once the implementation meets those requirements.
- Skip proposals for fixes that restore specified behavior and for refactoring, documentation, dependency, CI, or tooling changes that preserve intended behavior.
  If you need a proposal for that work, set `skip_specs: true` in the change's `.openspec.yaml`.

## Repository conventions

- Keep the README focused on getting started.
  Put public documentation in `docs/` and leave implementation details, exhaustive behavior descriptions, and links to specs out of the README.
- Prefer long CLI options (`--option`) over short options (`-o`) when available.
- Run `openspec` directly for interactive work.
- Put shared development commands and tool versions in `mise.toml` and update
  `mise.lock` with `mise lock` when tools change.
- Run `mise run format` before `mise run lint`.
- Run `mise run test` and `mise run build` separately, as CI does.
- Check what the tasks run before reporting test or build coverage.
