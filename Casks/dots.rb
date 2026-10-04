# Homebrew cask for dots (direct distribution, no App Store).
#
# This file is the source of truth; copy it into the tap repo on publish
# (github.com/AlmazKo/homebrew-tap -> Casks/dots.rb). release.sh patches
# `version` and `sha256` from the freshly notarized DMG on every release;
# the `url` interpolates #{version}, so only those two lines change.
cask "dots" do
  version "0.1"
  sha256 "9c6daf6b57389a8bbc581c7ce6fdfbdd6856263d039287c4eca9a51630ebec05"

  url "https://github.com/AlmazKo/Dots/releases/download/v#{version}/dots-#{version}.dmg"
  name "dots"
  desc "Tiny menu bar monitor for CPU, memory, GPU, latency and battery"
  homepage "https://github.com/AlmazKo/Dots"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "dots.app"

  # Launch at Login is a hand-written LaunchAgent, not SMAppService.
  uninstall launchctl: "almazko.dots",
            quit:      "almazko.dots",
            delete:    "~/Library/LaunchAgents/almazko.dots.plist"

  zap trash: [
    "~/Library/Caches/almazko.dots",
    "~/Library/Preferences/almazko.dots.plist",
  ]
end
