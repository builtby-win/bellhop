cask "bellhop" do
  version "0.3.8"
  sha256 "6793e26cc7fcbf5f82ef1b336050a0156ac69db345856b898dee8521e2bea901"

  url "https://github.com/builtby-win/bellhop/releases/download/v0.3.8/Bellhop.dmg",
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
