# Contributing

## Branching

- `main` is always deployable.
- Work happens on short-lived feature branches: `feature/<domain>-<short-desc>`,
  `fix/<domain>-<short-desc>`.
- Open a pull request into `main`; at least one review is required before
  merge.

## Commit messages

Use [Conventional Commits](https://www.conventionalcommits.org/):
`feat(course): add prerequisite validation`,
`fix(payments): correct refund rounding`.

## Before opening a PR

- Run the relevant unit/integration tests for the service or app you
  touched (`scripts/testing/`).
- Run lint/format checks.
- Update the relevant docs under `docs/` if you changed a domain's
  behavior, an API contract, or an event schema.

## Code ownership

See `.github/CODEOWNERS` for domain ownership. Cross-domain changes (event
contracts in `shared/contracts/`, API gateway routing, infrastructure
modules) should be flagged to the owning teams early.

## Local development

See the "Getting started" section in [README.md](./README.md).
