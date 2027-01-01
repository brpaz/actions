<div align="center">

<!-- Logo: add docs/images/logo.png and uncomment.
<img src="docs/images/logo.png" alt="Logo" width="128">
-->

# actions

[![CI](https://img.shields.io/github/actions/workflow/status/brpaz/actions/ci.yml?branch=main&label=CI&logo=github&style=for-the-badge)](https://github.com/brpaz/actions/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/brpaz/actions?style=for-the-badge)](./LICENSE)
[![Release](https://img.shields.io/github/v/release/brpaz/actions?style=for-the-badge)](https://github.com/brpaz/actions/releases/latest)

</div>

> Composite actions and reusable workflows for my repositories

## 🚀 Usage

Reference a release by its commit SHA. Renovate keeps it current.

### setup-nfpm

Installs [nfpm](https://nfpm.goreleaser.com/) on a Linux x86_64 runner.

```yaml
- uses: brpaz/actions/setup-nfpm@v1
```

### security-scan

Reusable workflow: Gitleaks on the history and Trivy on the repository, with the report in the job summary. The scans follow the `trivy.yaml` and `.gitleaks.toml` of the calling repository.

```yaml
name: Security scan

on:
  pull_request:
    branches: [main]
  push:
    branches: [main]
  schedule:
    - cron: '23 4 * * 1'

jobs:
  scan:
    uses: brpaz/actions/.github/workflows/security-scan.yml@v1
    permissions:
      contents: read
      pull-requests: read
```

## 🤝 Contributing

All contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). Report vulnerabilities as described in [SECURITY.md](SECURITY.md).

## 🫶 Support

If this project is useful to you, you can help by:

- Giving it a ⭐ on GitHub
- [Reporting bugs and suggesting features](https://github.com/brpaz/actions/issues)
- [Contributing a pull request](CONTRIBUTING.md)
- Sponsoring its development

<div align="center">

[![Sponsor on GitHub](https://img.shields.io/badge/Sponsor-db61a2?style=for-the-badge&logo=githubsponsors&logoColor=white)](https://github.com/sponsors/brpaz)
[![Buy Me A Coffee](https://img.shields.io/badge/Buy_Me_A_Coffee-ffdd00?style=for-the-badge&logo=buymeacoffee&logoColor=black)](https://www.buymeacoffee.com/Z1Bu6asGV)

</div>

## 📃 License

This project is licensed under the MIT license - see the [LICENSE](LICENSE) file for details.

## 📩 Contact

- **Email:** [oss@brunopaz.dev](mailto:oss@brunopaz.dev)
- **Issues:** [GitHub Issues](https://github.com/brpaz/actions/issues)
- **Source:** [https://github.com/brpaz/actions](https://github.com/brpaz/actions)
