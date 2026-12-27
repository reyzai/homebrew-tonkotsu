cask "tonkotsu" do
  version "1.0.0"
  sha256 "ff68141e4ef7622c79106bb4f44f44fb9eb92cd463c3462d7263dfbf85a74909"

  url "https://github.com/reyzai/tonkotsu/releases/download/v#{version}/Tonkotsu-#{version}-arm64.dmg"
  name "Tonkotsu"
  desc "Calendar for the menu bar"
  homepage "https://github.com/reyzai/tonkotsu"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tonkotsu.app"

  zap trash: "~/Library/Preferences/ai.reyz.tonkotsu.plist"
end
