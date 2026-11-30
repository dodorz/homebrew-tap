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

The formula installs prebuilt binaries from the upstream release assets (no
build dependencies, nothing has to run on the target platforms), so a new
upstream tag needs only a version and SHA-256 bump. Two ways to do it:

```sh
./script/bump          # latest GitHub release
./script/bump 0.2.2    # a specific tag
```

`script/bump` reads the release's `checksums.txt` and regenerates
`Formula/snsync.rb`; the scheduled `bump` workflow runs it every day and pushes
when the file changed. To do it by hand, the checksums are at:

```sh
VERSION=0.2.2
curl -fsSL "https://github.com/dodorz/snsync/releases/download/$VERSION/checksums.txt"
```

After editing, run the same checks CI runs:

```sh
brew audit --strict dodorz/tap/snsync
brew style dodorz/tap/snsync
brew install dodorz/tap/snsync && brew test snsync
```
