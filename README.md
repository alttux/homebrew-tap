# homebrew-tap

Official Homebrew tap for [alttux](https://github.com/alttux) projects.

## Installation

```bash
brew tap alttux/tap
brew trust alttux/tap   # required in Homebrew 7+ for Casks
```

### AnimeDlp (macOS GUI, Apple Silicon)

```bash
brew install --cask --no-quarantine alttux/tap/anime-dlp
```

> **Note:** `AnimeDlp.app` is not notarized with an Apple Developer ID. If you installed it without `--no-quarantine`, remove the quarantine attribute before launching:
> ```bash
> xattr -dr com.apple.quarantine /Applications/AnimeDlp.app
> ```

### AnimeDlp CLI

```bash
brew install alttux/tap/anime-dlp-cli
```
