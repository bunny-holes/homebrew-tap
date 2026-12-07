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

`Casks/burrow.rb` is updated by Burrow's release workflow. Don't edit it by hand:
change [`deploy/mac/burrow.rb.in`](https://github.com/bunny-holes/burrow/blob/main/deploy/mac/burrow.rb.in) instead.
