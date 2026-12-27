cask "tonkotsu" do
  version "1.0.3"
  sha256 "4a0cf033fcb276217db1bb647b6a2219b553e1bf340953309a3ea4ebb5790bb3"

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
