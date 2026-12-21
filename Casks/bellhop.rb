cask "bellhop" do
  version "0.3.9"
  sha256 "b6346529fea05b317010f12733c739de66ac5df1a4354e14aed1cd4a56bd8de1"

  url "https://github.com/builtby-win/bellhop/releases/download/v0.3.9/Bellhop.dmg",
      verified: "github.com/builtby-win/bellhop/"
  name "Bellhop"
  desc "Notification Center and live banners from the keyboard"
  homepage "https://bellhop.builtby.win/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Bellhop.app"

  zap trash: [
    "~/Library/Application Support/Bellhop",
    "~/Library/Caches/win.builtby.bellhop",
    "~/Library/Preferences/win.builtby.bellhop.plist",
    "~/Library/Saved Application State/win.builtby.bellhop.savedState",
  ]
end
