# Homebrew tap for NanoTorrent

[NanoTorrent](https://github.com/Power2All/nanotorrent) is a tiny, hackable
BitTorrent client.

```sh
brew install --cask power2all/nanotorrent/nanotorrent
```

That taps this repository and installs the app into `/Applications`, plus a
`nanotorrent` command for the command-line options. Apple Silicon only, macOS
11 or newer. `brew upgrade` keeps it current.

The app is not signed or notarised, so macOS blocks the first launch: open it
once with right-click > Open, or run

```sh
xattr -dr com.apple.quarantine /Applications/NanoTorrent.app
```

`brew uninstall --zap nanotorrent` also removes the settings, torrents and the
start-at-login entry.

## How it stays current

`.github/workflows/update.yml` checks NanoTorrent's latest release every six
hours and, when it is newer, commits the new version and checksum to
`Casks/nanotorrent.rb`. It can also be run by hand from the Actions tab.
