cask "burrow" do
  version "1.28.0"
  sha256 "61820eec45c27664fe98708bde0b41b7f85bea84c3015b41e97ac158b8bd092d"

  url "https://github.com/bunny-holes/burrow/releases/download/v#{version}/burrow-#{version}-macos-x86_64.dmg"
  name "Burrow"
  desc "Share one keyboard, mouse and trackpad between computers"
  homepage "https://github.com/bunny-holes/burrow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Burrow.app"

  zap trash: [
    "~/Library/Burrow",
    "~/Library/Preferences/io.github.bunny-holes.burrow.plist",
    "~/Library/Saved Application State/io.github.bunny-holes.burrow.savedState",
  ]

  caveats do
    requires_rosetta
    <<~EOS
      Burrow is not notarized by Apple yet, so macOS blocks it the first time it opens.
      Open it once, then choose Open Anyway in
        System Settings > Privacy & Security
      Burrow also needs Accessibility permission to control the keyboard and mouse.
    EOS
  end
end
