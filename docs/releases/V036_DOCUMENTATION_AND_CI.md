# v0.36.0 - Documentation organization and quality gate

## Completed
- Organized historical release notes under `docs/releases/` and technical/design/integration guidance under `docs/development/`.
- Kept `README.md` and `AGENTS.md` at root; added `docs/INDEX.md` and updated references.
- Added GitHub Actions workflow `.github/workflows/flutter_quality.yml` for Flutter dependency resolution, l10n generation, format, analyzer, tests, and locale parity.
- No level pack, game mechanic, or translation value changed in this version.

## Verification status
- ZIP integrity and locale key parity can be checked offline.
- GitHub Actions is configured but has not run. It is not a green build claim. Formatting, analyzer and widget tests may reveal pre-existing issues.
- Synchronized-chain rollout still needs a full Dart-compatible solver and verified level selection. Do not mark it complete yet.

## Release policy
A feature is DONE only after implementation, tests, localization QA when needed, and applicable device integration verification. Keep unresolved items visible in `AGENTS.md`.
