# Homebrew tap for Mirall

[Mirall](https://mirall.app) sends large files directly between computers, end-to-end encrypted,
with no cloud in between.

```sh
brew install --cask ok/tap/mirall
```

The cask installs the build for your Mac (Apple Silicon or Intel) from the
[GitHub release](https://github.com/ok/mirall/releases). Mirall then updates itself, as it does
when installed from [mirall.app](https://mirall.app/download/mac); `brew upgrade` leaves it alone.
`brew uninstall --zap --cask mirall` also removes Mirall's data on this Mac, including your
identity, so back it up first.

The cask follows new releases on its own: a daily job moves it to the newest release, with the
checksums from the release's `SHA256SUMS`.
