# Development Containers

[![MOJ Repository Compliance Badge](https://github-community.service.justice.gov.uk/repository-standards/api/.devcontainer/badge)](https://github-community.service.justice.gov.uk/repository-standards/technical-standard/repositories/.devcontainer)

## Contents

- [Benefits of Development Containers](#benefits-of-development-containers)
- [Adding a Development Container to a Project](#adding-a-development-container-to-a-project)
- [What are Features?](#what-are-features)
- [Ministry of Justice Features](#ministry-of-justice-features)
  - [APM](#apm)
  - [Astral](#astral)
  - [AWS](#aws)
  - [Cloud Platform](#cloud-platform)
  - [Container Structure Tests](#container-structure-tests)
  - [Google Cloud CLI](#google-cloud-cli)
  - [Kubernetes](#kubernetes)
  - [prek](#prek)
  - [Static Analysis](#static-analysis)
  - [Terraform](#terraform)
- [Creating a New Feature](#creating-a-new-feature)
- [Adding Features to a Development Container](#adding-features-to-a-development-container)
- [Contributing](#contributing)

This repository was created by Ministry of Justice's Dev Container Community of Practice. The goal is to release a foundational image for deployment, develop features that boost developer efficiency, and set a benchmark for using containerised development environments within the Ministry of Justice.
Additionally this repository serves documentation relating to the use and configuration of devcontainers within the Ministry of Justice.

Contact us on our Slack channel - [`#devcontainer-community`](https://moj.enterprise.slack.com/archives/C06DZ4F04JZ).

Read the official Dev Containers documentation on [Visual Studio Code](https://code.visualstudio.com/docs/devcontainers/create-dev-container).

## Benefits of Development Containers

1. **Consistency Across Environments** - Ensures that every developer in a team/project/product works with the same tools and configurations, reducing compatibility issues.

1. **Isolation from Local Machine** - Keeps project-specific settings and dependencies separate from the local environment, avoiding conflicts.

1. **Simplified Onboarding** - Allows new developers to quickly set up a pre-configured development environment, speeding up the onboarding process.

1. **Reproducibility** - Enhances the reliability of builds and tests across different environments by maintaining consistent settings.

1. **Tool Integration** - Offers seamless integration with development tools for efficient coding, debugging, and execution within the container.

1. **Portability** - Enables developers to move their development environments across machines and platforms easily without reconfiguration.

1. **Ease of Updates** - Facilitates straightforward updates and dependency management by allowing updates to be propagated through container images.

1. **GitHub Codespaces Integration** - Enables developers to access fully configured development environments in the cloud via [GitHub Codespaces](https://github.com/features/codespaces), enhancing flexibility and accessibility.

## Adding a Development Container to a Project

1. Create a `.devcontainer` folder in the root of your project.
1. Add a `devcontainer.json` file to the `.devcontainer` folder.
   There are a number of parameters which can be included in a devcontainer.json file, documented in the [Dev Container Metadata Reference](https://github.com/devcontainers/spec/blob/main/docs/specs/devcontainerjson-reference.md).
1. Populate the `devcontainer.json` file with the required settings:

```json
{
  "name": "devcontainer-example",
  "image": "ghcr.io/ministryofjustice/devcontainer-base:latest"
}
```

In the example above, the `name` parameter specifies the name of the development container, and the `image` parameter specifies the base image for the development container.

The latest `ghcr.io/ministryofjustice/devcontainer-base` image extends the [Dev Containers Ubuntu image](https://github.com/devcontainers/images/tree/main/src/base-ubuntu), currently using Ubuntu 26.04. The enhancements are documented in the [base image Dockerfile](https://github.com/ministryofjustice/.devcontainer/blob/main/images/base/Dockerfile).

## What are Features?

In the context of the Ministry of Justice Development Container community, features are built by the community to satisfy the specific needs of our developers and the challenges they face on a day to day basis.

Features created in the Dev Container community are described in the [containers.dev Features directory](https://containers.dev/features) and can be consumed when constructing a Development Container. From this point on, we will refer to these features as "Community Features" and Ministry of Justice feature as "Features".

Features are built using the [.devcontainer](https://github.com/ministryofjustice/.devcontainer/) GitHub repository and are designed to be modular and reusable. This means that features can be combined to create a custom development environment that meets the needs of a specific project or team.

Features can be used by Software Developers and those in Operations Roles to create consistent and reliable development environments for the applications and services they work on.

## Ministry of Justice Features

Features are located in the [features](https://github.com/ministryofjustice/.devcontainer/tree/main/features/src) folder in the Development Container GitHub repository. Each feature is listed below.

### APM

The APM feature installs Microsoft's Agent Package Manager ([`apm`](https://github.com/microsoft/apm)) CLI.

### Astral

The Astral feature installs Astral tools: [`uv`](https://github.com/astral-sh/uv) and [`ruff`](https://github.com/astral-sh/ruff).

### AWS

The AWS feature installs the [AWS CLI](https://aws.amazon.com/cli/) and [AWS SSO CLI](https://github.com/synfinatic/aws-sso-cli) .

### Cloud Platform

The Cloud Platform feature installs the [Cloud Platform CLI](https://user-guide.cloud-platform.service.justice.gov.uk/documentation/getting-started/cloud-platform-cli.html).

### Container Structure Tests

The Container Structure Tests feature installs the [container-structure-test](https://github.com/GoogleContainerTools/container-structure-test) CLI, this tool provides a powerful framework to validate the structure of a container image.

### Google Cloud CLI

The Google Cloud CLI feature installs the [`gcloud`](https://cloud.google.com/sdk/docs/install) CLI.

### Kubernetes

The Kubernetes feature installs:

- [kubectl](https://kubernetes.io/docs/reference/kubectl/overview/) - to interact with Kubernetes clusters

- [helm](https://helm.sh/docs/intro/install/) - the package manager for Kubernetes

- [ct](https://github.com/helm/chart-testing) - to lint and test Helm charts

### prek

The prek feature installs [`prek`](https://github.com/j178/prek), a fast, Rust-based alternative to pre-commit.

### Static Analysis

The Static Analysis feature installs:

- [checkov](https://www.checkov.io/)

### Terraform

The Terraform feature installs the [`terraform`](https://developer.hashicorp.com/terraform/cli/commands) CLI.

## Creating a New Feature

To add a new feature:

1. Clone the `.devcontainer` [repository](https://github.com/ministryofjustice/.devcontainer/).
1. Create a new feature in the [.devcontainer](https://github.com/ministryofjustice/.devcontainer/tree/main/features/src) GitHub repository.
1. Add the feature to the Development Container [Features](/documentation/features/features.html) documentation.
1. Add tests for the feature in the [.devcontainer](https://github.com/ministryofjustice/.devcontainer/tree/main/features/test) GitHub repository.

## Adding Features to a Development Container

To consume a feature, add the feature to the `features` array in the `devcontainer.json` file. An example of this is shown below:

```json
{
  "name": "devcontainer-example",
  "image": "ghcr.io/ministryofjustice/devcontainer-base:latest",
  "features": {
    "ghcr.io/devcontainers/features/docker-in-docker:2": {},
    "ghcr.io/ministryofjustice/devcontainer-feature/container-structure-test:0": {},
    "ghcr.io/ministryofjustice/devcontainer-feature/static-analysis:0": {}
  }
}
```

In the example above, the `features` array includes the `docker-in-docker`, `container-structure-test`, and `static-analysis` features. Note that the `docker-in-docker` feature is a community feature, while the other two features are Ministry of Justice features. Both types of features can be consumed in the same way.

## Contributing

The base branch requires all commits to be signed. Learn more in the [GitHub commit signature verification guide](https://docs.github.com/en/authentication/managing-commit-signature-verification/about-commit-signature-verification).
