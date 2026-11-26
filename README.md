# Homebrew tap

Casks for apps by Guik Consulting.

| Cask | App |
|---|---|
| `cumulus` | [Cumulus](https://cumulus.guik.io), your Xcode Cloud builds and minutes in the Mac menu bar ([source](https://github.com/guikbsx/xcode-cloud-companion)) |

## Cumulus

```bash
brew install --cask guikbsx/tap/cumulus
```

The cask installs `Cumulus.app` from the [GitHub releases](https://github.com/guikbsx/xcode-cloud-companion/releases) of the app, and links the `cumulus` command embedded in the app onto your `PATH`.

It requires macOS 26 (Tahoe) or later.

`brew upgrade` brings the next versions. To remove the app, and with `--zap` the data it keeps in its containers:

```bash
brew uninstall --cask cumulus
brew uninstall --zap --cask cumulus
```

Cumulus is also on the [Mac App Store](https://apps.apple.com/app/id6821029129). Both builds are the same app: install only one of them.
