# actions

Composite actions and reusable workflows for my repositories.

## setup-nfpm

Installs [nfpm](https://nfpm.goreleaser.com/) on a Linux x86_64 runner.

```yaml
- uses: brpaz/actions/setup-nfpm@main
```

## security-scan

Gitleaks on the git history. It follows the `.gitleaks.toml` of the calling repository, if there is one.

```yaml
jobs:
  scan:
    uses: brpaz/actions/.github/workflows/security-scan.yml@main
    permissions:
      contents: read
      pull-requests: read
```
