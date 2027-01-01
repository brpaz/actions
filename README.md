# actions

Composite actions and reusable workflows for my repositories.

Pin each use to the commit SHA of a [release](https://github.com/brpaz/actions/releases), with the version in a comment. Renovate then updates both.

## setup-nfpm

Installs [nfpm](https://nfpm.goreleaser.com/) on a Linux x86_64 runner.

```yaml
- uses: brpaz/actions/setup-nfpm@<commit-sha> # <version>
```

## security-scan

Gitleaks on the git history. It follows the `.gitleaks.toml` of the calling repository, if there is one.

```yaml
jobs:
  scan:
    uses: brpaz/actions/.github/workflows/security-scan.yml@<commit-sha> # <version>
    permissions:
      contents: read
      pull-requests: read
```

## Releasing

One version covers every action and workflow. Run the [Release workflow](https://github.com/brpaz/actions/actions/workflows/release.yml), or run the script from a clean `main` that is pushed:

```bash
./scripts/release.sh patch # or minor, major
```
