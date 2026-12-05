# Home Lab Infrastructure

Infrastructure-as-Code repository for managing self-hosted applications and services running on **Erebor**, a personal home lab.

The goal is to maintain a reproducible, Git-driven deployment environment where application development remains independent of the underlying infrastructure.

## Architecture

The deployment workflow follows a pull-based GitOps model.

```text
Application Repositories
        |
        v
   GitHub Actions
        |
        v
 GitHub Container Registry
        |
        v
 Infrastructure Repository
        |
        v
     Doco-CD
        |
        v
   Docker Compose
        |
        v
       Erebor
```

### Responsibilities

| Component | Responsibility |
|---|---|
| Application repositories | Source code, tests, Dockerfiles, and build instructions |
| GitHub Actions | Build and publish container images |
| GHCR | Container image registry |
| Infrastructure repository | Desired deployment state and environment-specific configuration |
| Doco-CD | Monitor the infrastructure repository and reconcile deployments |
| Docker Compose | Define and run application services |

Application repositories do not contain production deployment configuration or assumptions about the host filesystem layout.

## Repository Structure

```text
homelab-infra/
├── .doco-cd.yml
├── bootstrap.sh
├── doco-cd/
│   └── compose.yaml
└── apps/
    ├── westmarch-chronicle/
    │   └── compose.yaml
    ├── bar-admin/
    │   └── compose.yaml
    └── wardrobe/
        └── compose.yaml
```

### Deployment Configuration

Each application has an independent Docker Compose project.

The infrastructure repository controls:

- Container image versions.
- Network and port configuration.
- Persistent storage configuration.
- Environment-specific settings.
- Deployment lifecycle and restart policies.

Host-specific paths and configuration should be parameterized rather than embedded in application source code.

## Deployment Workflow

1. Application changes are developed in their respective repositories.
2. Changes are reviewed and merged into the default branch.
3. GitHub Actions builds and publishes a container image to GHCR.
4. An image update is proposed in this repository.
5. The infrastructure change is reviewed and merged.
6. Doco-CD detects the change through repository polling.
7. Doco-CD applies the desired configuration using Docker Compose.

The infrastructure repository's `main` branch represents the desired production state.

## Image Management

Container images are published to GitHub Container Registry.

Deployment configuration should use immutable image references, preferably image digests, to ensure deployments are reproducible.

Moving tags such as `latest` are reserved for development and initial testing, not production deployments.

## Security Conventions

- Never commit credentials, API keys, tokens, or secret environment files.
- Supply sensitive configuration through the deployment environment.
- Keep management interfaces and infrastructure services private.
- Grant automation only the permissions required for its responsibilities.
- Review infrastructure changes before they reach the deployment branch.
- Treat access to the Docker socket as privileged host access.

## Bootstrap

Doco-CD is installed on a host using the one-time bootstrap script:

```bash
./bootstrap.sh
```

The bootstrap process initializes Doco-CD and enables it to manage its own deployment from this repository.

Run the bootstrap only once per host.

## Current Applications

| Application | Description |
|---|---|
| Westmarch Chronicle | Daily AI-generated briefing and newspaper |
| Bar Admin | Mobile-oriented bar administration application |
| Wardrobe | Clothing inventory and outfit matching application |

The initial deployments use placeholder containers to validate the CI/CD and GitOps workflow before introducing the actual application implementations.

## Infrastructure Principles

- Git as the source of truth.
- Pull-based deployments rather than CI-driven SSH deployments.
- Independent application and infrastructure repositories.
- Immutable container versions.
- Reproducible deployments.
- Explicit separation between application requirements and deployment decisions.
- Minimal operational complexity.