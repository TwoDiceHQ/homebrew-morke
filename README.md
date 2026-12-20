# Two Dice Homebrew tap

The Homebrew tap for [Morke](https://morke.co/), the Mac app. It holds one cask, `Casks/morke.rb`.

```sh
brew tap twodicehq/morke
brew trust twodicehq/morke
brew install --cask morke
```

Homebrew 7 refuses a cask from a third-party tap until the tap is trusted, so `brew trust` comes before the install.

Morke needs macOS 14 (Sonoma) or later, and it must run from `/Applications` (the default `--appdir`): its
system extension activates only from there. After the install, the app updates itself through Sparkle, so the cask
is marked `auto_updates` and `brew upgrade` leaves it alone.

## How a release bumps it

This repository is public and generated: its source of truth is `publish/homebrew-tap/` in the Morke client
repository, edited there and pushed here, never the reverse. Each Mac release, once its DMG is served at
`https://morke.co/releases/mac/Morke-<marketing>-<build>.dmg`:

1. Set `version "<marketing>,<build>"` and the served DMG's `sha256` (`curl -sSL <url> | shasum -a 256`) in
   `Casks/morke.rb`.
2. `brew audit --cask --strict --online twodicehq/morke/morke` and `brew livecheck --cask twodicehq/morke/morke`
   (it must read the new version from `https://morke.co/appcast.xml`).
3. Commit in the Morke client repository, then push `publish/homebrew-tap/` to
   `git@github.com:TwoDiceHQ/homebrew-morke.git`.
