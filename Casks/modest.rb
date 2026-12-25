cask "modest" do
  version "0.4"
  sha256 "756da65a23c41de19c82c754df9e1deb6fff2d3d7f445c44c607355734b8ea00"

  url "https://github.com/AlmazKo/Modest/releases/download/v#{version}/Modest-#{version}.dmg"
  name "Modest"
  desc "Native text editor with folder scopes and Git integration"
  homepage "https://github.com/AlmazKo/Modest"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Modest.app"

  zap trash: [
    "~/Library/Application Support/Modest",
    "~/Library/Preferences/app.modest.editor.plist",
    "~/Library/Saved Application State/app.modest.editor.savedState",
  ]
end
