# meeshh/homebrew-tap

Homebrew casks for [purr](https://github.com/meeshh/purr), a small, fast GPU terminal for macOS.

```sh
brew trust --cask meeshh/tap/purr   # Homebrew 7 loads casks from other taps only once trusted
brew install --cask meeshh/tap/purr
```

`brew upgrade --cask purr` updates it, and `brew uninstall --cask --zap purr` also removes its settings.

`Casks/purr.rb` is written by purr's [release workflow](https://github.com/meeshh/purr/blob/main/.github/workflows/release.yml)
on every release; please don't edit it by hand. Issues belong in [meeshh/purr](https://github.com/meeshh/purr/issues).
