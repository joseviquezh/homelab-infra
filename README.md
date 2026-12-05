# Home Lab Infrastructure

Centralized deployment configuration for applications running on Erebor.

## Repository structure

- `apps/`: Independent Docker Compose projects.
- `.doco-cd.yml`: Doco-CD deployment definitions.

## Deployment model

Application repositories build and publish container images to GitHub Container Registry (GHCR).

This repository defines which image versions are deployed and how each application runs.

Doco-CD monitors this repository and applies changes using Docker Compose.

## Conventions

- Use immutable image tags or digests for deployments.
- Keep application source code outside this repository.
- Keep deployment-specific configuration here.
- Never commit secrets or credentials.
- Avoid hardcoding host-specific filesystem paths.
- Keep each application independently deployable.

## Applications

| Application | Container port | Host port |
|---|---:|---:|
| Westmarch Chronicle | 80 | 8081 |
| Bar Admin | 80 | 8082 |
| Wardrobe | 80 | 8083 |