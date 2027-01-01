# AGENTS.md

Composite actions and reusable workflows for my repositories

Composite actions, one folder each, and reusable workflows in `.github/workflows/`.

## Commands

Run inside the devenv shell: `devenv shell -- <command>`. Before finishing a change, run `task ci`. The actions and workflows are only exercised by `ci.yml` on GitHub.

## Conventions

- Inputs of actions and reusable workflows are public interfaces: document them in `README.md`.
- Pass inputs to scripts through `env`, never by interpolating `${{ }}` into `run`.
- Pin actions to a commit SHA with the version in a comment.
- Cover each action and reusable workflow with a job in `ci.yml`.

## Boundaries

- Commits and PR titles follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/).
- Renovate updates dependency versions. Do not bump them unless asked.
- Never commit secrets or `.env` files with real values.

## Docs

- [Contributing](CONTRIBUTING.md): setup, workflow, releases
- [Architecture decisions](docs/adr/README.md): record significant decisions here
