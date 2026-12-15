cask "modest" do
  version "0.1"
  sha256 "c04020a6b08785ac074a68982842b2828c721263af3526e9366adf35f25fd371"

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
