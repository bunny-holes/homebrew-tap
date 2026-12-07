cask "burrow" do
  arch arm: "arm64", intel: "x86_64"

  version "1.28.1"
  sha256 arm:   "31731f644b01b737f01de1c0d107b698c3341e7484c6c044010fd56c76a74776",
         intel: "55852139bf44527ca105cb5c158562e4cb0aa4e8509a0d44e223fb26588f2dd1"

  on_arm do
    depends_on macos: :sonoma
  end
  on_intel do
    depends_on macos: :monterey
  end

  url "https://github.com/bunny-holes/burrow/releases/download/v#{version}/burrow-#{version}-macos-#{arch}.dmg"
  name "Burrow"
  desc "Share one keyboard, mouse and trackpad between computers"
  homepage "https://github.com/bunny-holes/burrow"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Burrow.app"

  zap trash: [
    "~/Library/Burrow",
    "~/Library/Preferences/io.github.bunny-holes.burrow.plist",
    "~/Library/Saved Application State/io.github.bunny-holes.burrow.savedState",
  ]

  caveats <<~EOS
    Burrow is not notarized by Apple yet, so macOS blocks it the first time it opens.
    Open it once, then choose Open Anyway in System Settings > Privacy & Security.
    Burrow also needs Accessibility permission to control the keyboard and mouse.
  EOS
end
