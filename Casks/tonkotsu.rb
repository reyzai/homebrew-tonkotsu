cask "tonkotsu" do
  version "1.0.2"
  sha256 "914a512f4ea7dc7d11ea6fe3c5f7376860c3c12aa91b6b072b611885844c5558"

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
