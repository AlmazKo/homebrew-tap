cask "modest" do
  version "0.1"
  sha256 "362bebd700bd200bcf20d5765fa5e5c775bc1fbfd2c2805d6607be84266f4cf4"

  url "https://github.com/AlmazKo/Modest/releases/download/v#{version}/Modest-#{version}.dmg"
  name "Modest"
  desc "Native text editor with folder scopes and Git integration"
  homepage "https://github.com/AlmazKo/Modest"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Modest.app"

  zap trash: [
    "~/Library/Application Support/Modest",
    "~/Library/Preferences/app.modest.editor.plist",
    "~/Library/Saved Application State/app.modest.editor.savedState",
  ]
end
