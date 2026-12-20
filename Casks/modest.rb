cask "modest" do
  version "0.3"
  sha256 "ffdad4fb5af4d71fb485cfe3a40ed40cfa7b1412592f704c7639b9ed6d6bc2ff"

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
