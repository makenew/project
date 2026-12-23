# Project Skeleton

[![GitHub Actions](https://github.com/makenew/project/actions/workflows/check.yml/badge.svg)](https://github.com/makenew/project/actions/workflows/check.yml)

Skeleton for a software project.

## Description

<!-- makenew:start -->

Bootstrap a new project in less than a minute.

### Features

- Manage development tools and run tasks with [mise].
- Spec-driven development with [OpenSpec].
- Linting and code formatting with [Biome].
- Automated version management with [semantic-release][feature-semantic-release].
- Continuous checks and tests with [GitHub Actions].
- Consistent coding with [EditorConfig].
- Start coding instantly with [GitHub Codespaces].

[Biome]: https://biomejs.dev/
[EditorConfig]: https://editorconfig.org/
[GitHub Actions]: https://github.com/features/actions
[GitHub Codespaces]: https://github.com/features/codespaces
[OpenSpec]: https://github.com/Fission-AI/OpenSpec
[feature-semantic-release]: https://semantic-release.gitbook.io/semantic-release/

### Bootstrapping a New Project

You will need [mise].

1. Create an empty (**non-initialized**) repository on GitHub.

1. Clone the main branch of this repository with

   ```text
   $ git clone --single-branch https://github.com/makenew/project.git new-project
   $ cd new-project
   ```

   Optionally, reset to the latest [release] with

   ```text
   $ git reset --hard <version-tag>
   ```

1. Run

   ```text
   $ ./makenew.sh
   ```

   This will replace the boilerplate, delete itself,
   remove the git remote, remove upstream tags,
   and stage changes for commit.

1. Install the development dependencies and configure [OpenSpec] with

   ```text
   $ mise trust
   $ mise install
   $ openspec init
   ```

1. Review, commit, and push the changes to GitHub with

   ```text
   $ git add --update
   $ git diff --cached
   $ git commit -m "Replace makenew boilerplate"
   $ git remote add origin git@github.com:<user>/<new-project>.git
   $ git push -u origin main
   ```

[release]: https://github.com/makenew/project/releases

### Updating from this skeleton

If you want to pull in future updates from this skeleton,
you can fetch and merge in changes from this repository.

Add this as a new remote with

```text
$ git remote add upstream git@github.com:makenew/project.git
```

You can then fetch and merge changes with

```text
$ git fetch --no-tags upstream
$ git merge upstream/main
```

<!-- makenew:end -->

## Development and Testing

### Quickstart

```text
$ git clone https://github.com/makenew/project.git
$ cd project
$ mise trust
$ mise install
```

Primary development tasks are defined in `mise.toml`.
View them with

```text
$ mise tasks
```

### Source Code

The [source code] is hosted on GitHub.
Clone the project with

```text
$ git clone https://github.com/makenew/project.git
```

[source code]: https://github.com/makenew/project

### Requirements

You will need [mise].

Install the development dependencies with

```text
$ mise install
```

[mise]: https://mise.jdx.dev/getting-started.html

### Tests

Lint code with

```text
$ mise run lint
```

Format code with

```text
$ mise run format
```

Run tests with

```text
$ mise run test
```

Build the project with

```text
$ mise run build
```

### Publishing

Push a new tag to create a GitHub release with generated release notes.
Use a `v`-prefixed [SemVer] tag such as `v1.2.3-rc.1` for a prerelease.

[SemVer]: https://semver.org/

#### Automatic

Create the first release manually with a tag such as `v0.1.0`.
New versions are released automatically with [semantic-release]
as long as commits follow the [Angular Commit Message Conventions].

[Angular Commit Message Conventions]: https://semantic-release.gitbook.io/semantic-release/#commit-message-format
[semantic-release]: https://semantic-release.gitbook.io/semantic-release/

#### Manual

Publish a new version by triggering a [version workflow_dispatch on GitHub Actions].
Set the `version` input to an explicit tag name or to `major`, `minor`, or `patch`.
These increments use the highest stable `v`-prefixed SemVer tag
on the selected branch.

This may be done on the web or using the [GitHub CLI] with

```text
$ gh workflow run version.yml --raw-field version=<version>
```

[GitHub CLI]: https://cli.github.com/
[version workflow_dispatch on GitHub Actions]: https://github.com/makenew/project/actions?query=workflow%3Aversion

## GitHub Actions

GitHub Actions dependencies are pinned in the [Actions lockfile].

[Actions lockfile]: https://docs.github.com/en/actions/how-tos/secure-your-work/lock-workflow-dependencies

### Secrets for Optional GitHub Actions

The version and format GitHub actions require a user with write access to the repository.
Set these additional secrets to enable the actions:

- `GH_TOKEN`: A personal access token for the user.
- `GIT_USER_NAME`: The name to set for Git commits.
- `GIT_USER_EMAIL`: The email to set for Git commits.
- `GPG_PRIVATE_KEY`: The [GPG private key].
- `GPG_PASSPHRASE`: The GPG key passphrase.

[GPG private key]: https://github.com/marketplace/actions/import-gpg#prerequisites

## Contributing

Please submit and comment on bug reports and feature requests.

To submit a patch:

1. Fork it (<https://github.com/makenew/project/fork>).
1. Create your feature branch (`git checkout -b my-new-feature`).
1. Make changes.
1. Commit your changes (`git commit -am 'Add some feature'`).
1. Push to the branch (`git push origin my-new-feature`).
1. Create a new Pull Request.

## License

This project is licensed under the MIT license.

## Warranty

This software is provided by the copyright holders and contributors "as is" and
any express or implied warranties, including, but not limited to, the implied
warranties of merchantability and fitness for a particular purpose are
disclaimed.
In no event shall the copyright holder or contributors be liable for
any direct, indirect, incidental, special, exemplary, or consequential damages
(including, but not limited to, procurement of substitute goods or services;
loss of use, data, or profits; or business interruption) however caused and on
any theory of liability, whether in contract, strict liability, or tort
(including negligence or otherwise) arising in any way out of the use of this
software, even if advised of the possibility of such damage.
