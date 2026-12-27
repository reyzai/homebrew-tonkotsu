cask "tonkotsu" do
  version "1.0.1"
  sha256 "1818e811e927777abeae86fe1eded863ccf04b33ca88894322bb1f288f2076d3"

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
