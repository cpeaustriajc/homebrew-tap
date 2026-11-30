# cpeaustriajc/tap

Homebrew formulas for [earnest](https://github.com/cpeaustriajc/earnest), a model checker for models written in TypeScript or Rust.

```sh
brew install cpeaustriajc/tap/earnest
```

The `update earnest` workflow runs each hour. It reads the newest earnest release, checks each archive against its `.sha256` file, and commits a new `Formula/earnest.rb` when the version changes. Run it by hand from the Actions tab to update the tap right after a release.
