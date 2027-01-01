# Contributing to actions

Thank you for taking the time to contribute to actions.

## Ways to contribute

- Report a bug or suggest a feature in the [issues](https://github.com/brpaz/actions/issues). Search the existing ones first.
- Improve the documentation.
- Send a pull request. Open an issue before starting a large change.

Report vulnerabilities as described in [SECURITY.md](SECURITY.md).

## Getting started

This project uses [devenv](https://devenv.sh/), which defines the tools, runtimes and Git hooks in `devenv.nix` using [Nix](https://nixos.org/). Everyone gets the same versions, pinned in `devenv.lock`, without installing them one by one or changing what is already on the system. It is the recommended way to work on the project.

### Prerequisites

- [devenv](https://devenv.sh/getting-started/)
- [direnv](https://direnv.net/docs/installation.html), optional: loads the environment when you enter the folder

### Setup

```bash
git clone https://github.com/brpaz/actions.git
cd actions
direnv allow
```

The shell provides the tools and installs the Git hooks. Without direnv, open it with `devenv shell`.

### Alternatives

If you cannot install devenv, use the dev container, which runs the same environment:

- [GitHub Codespaces](https://codespaces.new/brpaz/actions)
- [DevPod](https://github.com/skevetter/devpod): `devpod up https://github.com/brpaz/actions`

## Commands

| Command | Does |
| --- | --- |
| `task lint` | Lints the actions and the workflows |
| `task ci` | Runs the checks that work without GitHub |

`task --list` shows the tasks.

## Commit guidelines

This project uses the [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) specification for commit messages. It keeps the history consistent and readable. A Git hook checks that each message follows this format:

```text
<type>(<optional scope>): <description>
```

| Type          | Use for                                                   |
| ------------- | --------------------------------------------------------- |
| `feat`        | A new feature                                             |
| `fix`         | A bug fix                                                 |
| `perf`        | A performance improvement                                 |
| `refactor`    | A code change that neither fixes a bug nor adds a feature |
| `docs`        | Documentation only                                        |
| `test`        | Tests only                                                |
| `build`, `ci` | The build or the CI workflows                             |
| `chore`       | Other maintenance                                         |

A breaking change is marked with `!`, as in `feat!: drop the old API`, or with a `BREAKING CHANGE:` footer. Each commit should contain a single change.

The release notes are generated from these messages. A commit with `[skip changelog]` in its message is left out of them.

## Pull requests

External contributors fork the repository and open the pull request from a branch based on `main`. Pull requests are squash merged, so the title becomes the commit message.

Pull request titles follow the same Conventional Commits format, and the description explains what changes and why. Before asking for a review, please go through the checklist of the [pull request template](.github/PULL_REQUEST_TEMPLATE.md).

A reminder on the pull request after a week without a review is welcome.

## Releases

A push to `main` updates the draft release from the commits since the last one. Publishing the draft releases the version and updates the changelog.
Publishing also moves the major version tag, such as `v1`, to the release.

## Further reading

- [Architecture decisions](docs/adr/README.md)

## License

Contributions are licensed under the project's [MIT license](LICENSE).
