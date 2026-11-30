# homebrew-tap

Homebrew formulae for [dodorz](https://github.com/dodorz)'s tools.

## Usage

```sh
brew install dodorz/tap/snsync
```

`brew install dodorz/tap/snsync` taps the repository and trusts just that
formula (Homebrew ≥ 6 requires non-official taps to be trusted). To install by
short name afterwards:

```sh
brew tap dodorz/tap
brew trust --formula dodorz/tap/snsync
brew install snsync
```

## Formulae

| Formula | Description |
| ------- | ----------- |
| `snsync` | Two-way sync between a Simplenote account and a local Markdown directory |

## Updating

Install prebuilt binaries from the upstream release assets (no build
dependencies), so a new upstream tag needs only a version and SHA-256 bump:

```sh
brew bump-formula-pr --no-browse --no-fork dodorz/tap/snsync   # or edit by hand
```

The checksums are published in the release's `checksums.txt`:

```sh
VERSION=0.2.2
curl -fsSL "https://github.com/dodorz/snsync/releases/download/$VERSION/checksums.txt"
```
