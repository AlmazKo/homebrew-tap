cask "modest" do
  version "0.2"
  sha256 "7c223ddd7cd97a308bf6b127bca3e110fc8621e18351bb090bd28ffd8937d0a0"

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
