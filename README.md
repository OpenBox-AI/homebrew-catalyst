# Catalyst Homebrew app

Install [OpenBox Catalyst](https://github.com/OpenBox-AI/catalyst), the desktop app that checks what your coding agents are about to do. It needs macOS 13 or later, on Apple silicon or Intel.

```sh
brew trust openbox-ai/catalyst
brew install --cask openbox-ai/catalyst/openbox
```

If you already installed OpenBox from a download, add `--force` so Homebrew replaces that copy.

Then open **OpenBox** and follow setup. Catalyst is in pre-release, so this tap installs the newest release candidate until there is a stable version.

## Update

```sh
brew update && brew upgrade --cask openbox
```

Reopen OpenBox afterwards. If **Protection → Agents** offers **Update Protection**, choose it.

## Remove

1. In OpenBox, choose **Settings → General → Uninstall OpenBox**. This turns protection off and removes the hooks from your coding agents.
2. Run `brew uninstall --cask openbox`. Add `--zap` to remove the app's window data too.

`brew uninstall` on its own removes only the app. The hooks keep running without it.

## Maintaining

`.github/workflows/bump.yml` checks for a new Catalyst release every hour, test-installs it and commits the new version. To do it by hand, run `scripts/bump` or `scripts/bump v0.3.0-rc.10`, then commit.
