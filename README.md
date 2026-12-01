# ci

`Settings -> Rulesets -> Rulesets -> New ruleset -> New branch ruleset`

- Ruleset Name -> Protect main
- Enforcement status -> Active
- Target branches -> Add target -> Include default branch
- Branch rules
  - Restrict deletions
  - Require a pull request before merging
  - Require status checks to pass
    - Require branches to be up to date before merging
    - Add checks -> `validate`
  - Block force pushes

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