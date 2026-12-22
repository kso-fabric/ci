# ci

> Changes to reusable workflows require a new version tag. Repositories referencing @v1 will not automatically receive changes committed to main.

## Branch protection

`Settings -> Rulesets -> Rulesets -> New ruleset -> New branch ruleset`

- Ruleset Name -> Protect main
- Enforcement status -> Active
- Target branches -> Add target -> Include default branch
- Branch rules
  - Restrict deletions
  - Require a pull request before merging
  - Require status checks to pass
    - Require branches to be up to date before merging
    - Add checks -> validate / validate (select the check suggested by GitHub after its first successful run)
  - Block force pushes

> Or import `protect_main.json`

## Parameters

Default values.

| Parameter | Description | `maven-validate.yml` | `maven-release.yml` |
| --- | --- | --- | --- |
| `java-version` | Java version used for building and testing. | `'25'` | `'25'` |
| `publish-maven` | Enables publishing Maven artifacts to GitHub Packages. | - | `true` |
| `maven-modules` | Comma-separated list of Maven reactor modules to publish. Empty value selects all modules. Required dependencies are also built using -am. | - | `''` |
| `publish-docker` | Enables building and publishing a Docker image to GHCR. | - | `false` |
| `docker-platforms` | Target platforms for the Docker image. | - | `'linux/amd64,linux/arm64'` |

Other values:

| Property | Value |
| --- | --- |
| Project version	| Root POM project.version |
| Release tag | `v<version>` |
| Maven repository | `https://maven.pkg.github.com/<repository>` |
| Docker image | `ghcr.io/<repository>`|
| Docker version tag | `v<version> `|
| Docker latest tag | latest |
| Release branch | main |
| Java distribution | temurin |
| Runner | ubuntu-latest |

## Release Rules

- Pull requests to `main` trigger validation.
- Pushes to `main` trigger the release workflow.
- Versions must follow `X.Y.Z`.
- SNAPSHOT versions are not published.
- Existing Git tags are not overwritten.
- Git tags are created only after successful publishing.
- Docker images are published with `vX.Y.Z` and `latest` tags.

## Usage

```yaml
name: Validate Service Info

on:
  pull_request:
    branches:
      - main

permissions:
  contents: read
  packages: read

jobs:
  validate:
    uses: kso-fabric/ci/.github/workflows/maven-validate.yml@v1
```

```yaml
name: Release Service Info

on:
  push:
    branches:
      - main
  workflow_dispatch:

permissions:
  contents: write
  packages: write

jobs:
  release:
    uses: kso-fabric/ci/.github/workflows/maven-release.yml@v1
```

Add this for skipping deployment of a module:

```xml
<properties>
    <maven.deploy.skip>true</maven.deploy.skip>
</properties>
```