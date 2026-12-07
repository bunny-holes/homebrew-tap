# Burrow Homebrew tap

Homebrew cask for [Burrow](https://github.com/bunny-holes/burrow),
keyboard and mouse sharing with native trackpad input from macOS to Windows.

```sh
brew install --cask bunny-holes/tap/burrow
```

Homebrew 6 and later ask you to trust third-party taps.
Installing with the full name above trusts only the Burrow cask.
To update it later with `brew upgrade`, the cask stays trusted.

Burrow is not notarized by Apple yet, so macOS blocks it the first time it opens.
Open it once, then choose **Open Anyway** in **System Settings > Privacy & Security**.

`Casks/burrow.rb` is rendered by the [update-cask](.github/workflows/update-cask.yml) workflow,
which checks Burrow's latest release every six hours and can also be run by hand. Don't edit the cask:
change [`deploy/mac/burrow.rb.in`](https://github.com/bunny-holes/burrow/blob/main/deploy/mac/burrow.rb.in) instead.
