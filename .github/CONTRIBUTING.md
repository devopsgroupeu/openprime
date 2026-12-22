# CONTRIBUTING

## 📌 Why Read This?

Following these guidelines helps ensure your time and ours is well respected. Clear, thoughtful contributions improve response time, reduce confusion, and increase the likelihood of your changes being merged.

This repository holds the Docker Compose stack for running OpenPrime locally and the `openprime` umbrella Helm chart. The components themselves live in their own repositories, listed in the [README](../README.md#components).

## 🤝 What You Can Contribute

- Bug reports and feature requests
- Fixes to the Compose stack or the Helm chart
- Documentation improvements
- CI improvements

## 🙅‍♂️ What We're Not Looking For

- Feature suggestions that lack context or a use case
- Support questions: read the [documentation](https://docs.openprime.io) first
- Unreviewed PRs touching core design without discussion

If unsure, [open an issue](https://github.com/devopsgroupeu/openprime/issues/new/choose) to talk first.

## 🔒 Code of Conduct

Please review our [Code of Conduct](CODE_OF_CONDUCT.md). We're committed to fostering a safe, inclusive environment for everyone.

## 🚀 Your First Contribution

### 🛠 Getting Started

- Fork the repository and clone it
- Create a branch: `git checkout -b fix/your-change`
- Make your change and test it (see below)
- Push your branch and open a pull request against `main`

If your change is _non-trivial_, open an issue first so we can discuss.

### 🧪 Testing Your Change

CI runs these checks on every pull request; running them locally first saves a round trip.

Compose stack:

```bash
docker compose up -d --wait
```

Every service must report healthy. `docker compose down -v` resets the stack.

Helm chart:

```bash
helm dependency build charts/openprime
helm lint charts/openprime --strict -f charts/openprime/ci/test-values.yaml
helm template ci charts/openprime -f charts/openprime/ci/test-values.yaml > /dev/null
```

For changes to what the chart deploys, also install it on a local [kind](https://kind.sigs.k8s.io/) cluster as described in the [Kubernetes guide](https://docs.openprime.io/docs/deployment/kubernetes).

### 🔁 Obvious Fix Policy

You don't need to open an issue for:

- Fixing typos or formatting
- Comment updates
- Minor `README` changes
- `.gitignore` tweaks

Just go ahead and **open a pull request**.

### 🐛 Reporting Bugs

Use the [bug report form](https://github.com/devopsgroupeu/openprime/issues/new/choose). It asks for the steps to reproduce, the expected and actual behaviour, how you run OpenPrime (Compose or Helm) and any logs.

Security issue? Please do **NOT open a public issue**; follow the [security policy](SECURITY.md).

### 💡 Suggesting Features

Use the [feature request form](https://github.com/devopsgroupeu/openprime/issues/new/choose). Explain why the feature is needed, a possible approach and the alternatives you considered.

### 🔍 Code Review Process

- A maintainer will review your PR within 7 days
- We may ask for changes before merging
- Keep commits focused; pull requests are squash-merged
- Stay responsive — stale PRs may be closed after 2 weeks of inactivity

### ✍️ Pull Request Titles

Pull requests are squash-merged, so the PR title becomes the commit on `main`. It must follow [Conventional Commits](https://www.conventionalcommits.org/) (`type(scope): description`, lowercase description); CI checks it. The type decides the next release of the chart:

| Type | Use for | Release |
|---|---|---|
| `feat` | new features | minor |
| `fix`, `perf`, `refactor`, `docs`, `build`, `revert` | fixes and other changes | patch |
| `ci`, `chore`, `test`, `style` | CI and maintenance | none |

A breaking change (`feat!:` or a `BREAKING CHANGE:` footer) releases a new major version.

### 🌐 Community

- Discuss in [GitHub Issues](https://github.com/devopsgroupeu/openprime/issues)
- Maintained by [**DevOpsGroup s. r. o.**](https://devopsgroup.sk/)

We appreciate your time and contributions. Let's build something great together 🚀