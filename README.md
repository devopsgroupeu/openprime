# OpenPrime

[![CI](https://github.com/devopsgroupeu/openprime/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/devopsgroupeu/openprime/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/devopsgroupeu/openprime)](https://github.com/devopsgroupeu/openprime/releases)

OpenPrime is an open-source platform for designing cloud infrastructure in a web interface and generating the code to deploy it: Terraform, Helm values and ArgoCD manifests.

You describe an environment, and OpenPrime generates a ready-to-commit repository for it. OpenPrime is in beta. It currently supports AWS (VPC, EKS, RDS and more); Azure, GCP and on-premise are planned.

![OpenPrime dashboard](docs/images/environments.png)

## Quick start

You need [Docker](https://docs.docker.com/get-docker/) with Docker Compose v2 and internet access (the generator fetches its templates from GitHub).

```bash
git clone https://github.com/devopsgroupeu/openprime.git
cd openprime
docker compose up -d --wait
```

The first start pulls the images, so it can take a few minutes. When the command returns, all services are healthy.

1. Open <http://localhost:3000> and sign up.
2. Create an environment.
3. Choose **Generate repository** and download the ZIP with the generated Terraform, Helm and ArgoCD code.

You do not need AWS credentials or a Git repository for this. AWS credentials are only needed for the optional Terraform backend step (OpenPrime creates an S3 bucket for the Terraform state), and pushing the generated repository to Git needs a Git repository and its deploy key.

The AI assistant (Aura) does not answer locally: it needs Amazon Bedrock, which this stack does not configure. There is no password reset by e-mail either, because the stack has no mail server; an admin can set a new password in the [Keycloak admin console](#keycloak-admin-console).

### Ports

| Port | Service |
|------|---------|
| 3000 | Web UI |
| 3001 | Backend API |
| 8080 | Keycloak (sign-in) |

The ports are bound to `127.0.0.1`. If one of them is already in use, stop what uses it before starting the stack.

### Stop and reset

```bash
docker compose down      # stop, keep your data
docker compose down -v   # stop and delete all data and generated secrets
```

### Keycloak admin console

The admin console is at <http://localhost:8080/admin>. The user is `admin`. The password is generated on the first start; print it with:

```bash
docker compose exec postgres cat /secrets/keycloak-admin-password
```

All passwords and keys are generated on the first start and stored in the Docker volume `openprime-secrets`. Nothing secret is stored in this repository.

### Local use only

This stack is meant for trying OpenPrime on your own machine. Keycloak runs in development mode, traffic is plain HTTP, and every service that mounts the secrets volume can read all of the generated secrets. Do not expose the stack to the internet.

## Install on Kubernetes

The `openprime` Helm chart installs the same components on any Kubernetes cluster:

```bash
helm upgrade --install openprime oci://ghcr.io/devopsgroupeu/helm/openprime \
  --namespace openprime --create-namespace -f my-values.yaml --wait --timeout 15m
```

The [Kubernetes guide](https://docs.openprime.io/docs/deployment/kubernetes) shows how to write `my-values.yaml`, use a Secret you manage yourself and try the chart on kind. The chart lives in [charts/openprime](charts/openprime).

## How it works

You describe an environment in the web UI. Injecto combines your values with the [infrastructure templates](https://github.com/devopsgroupeu/openprime-infra-templates) and produces a repository with Terraform, Helm values and ArgoCD manifests. StateCraft can optionally create the S3 bucket for the Terraform state.

![OpenPrime architecture overview](docs/images/architecture-overview.svg)

## Components

| Component | What it does | Repository |
|-----------|--------------|------------|
| Web UI | React application served by nginx | [openprime-app](https://github.com/devopsgroupeu/openprime-app) |
| Backend API | REST API and job worker; coordinates generation | [openprime-app-backend](https://github.com/devopsgroupeu/openprime-app-backend) |
| Keycloak | Sign-in and registration; the realm is imported on the first start from `keycloak/openprime-realm.json` | [openprime-keycloak](https://github.com/devopsgroupeu/openprime-keycloak) |
| Injecto | Renders the templates with your environment data | [Injecto](https://github.com/devopsgroupeu/Injecto) |
| StateCraft | Creates the S3 bucket for the Terraform backend (optional) | [StateCraft](https://github.com/devopsgroupeu/StateCraft) |
| Infrastructure templates | Terraform, Helm and ArgoCD templates the generated repository is built from | [openprime-infra-templates](https://github.com/devopsgroupeu/openprime-infra-templates) |
| PostgreSQL | Stores application and Keycloak data; this stack runs the official `postgres` image | [openprime-postgres](https://github.com/devopsgroupeu/openprime-postgres) (Helm chart for Kubernetes) |

## Documentation

Full documentation is at [docs.openprime.io](https://docs.openprime.io).

## Issues and roadmap

Found a bug or have an idea? [Open an issue](https://github.com/devopsgroupeu/openprime/issues). The [roadmap](https://docs.openprime.io/docs/roadmap) shows what is planned, and issues in this repository are how you influence it.

## Contributing

Contributions are welcome. Read the [contributing guide](.github/CONTRIBUTING.md) before you open a pull request, and report security issues privately as described in the [security policy](.github/SECURITY.md).
