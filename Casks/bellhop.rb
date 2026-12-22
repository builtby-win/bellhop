cask "bellhop" do
  version "0.4.0"
  sha256 "dc60623b51bd9b1ab5a2fde51c008cbf17b4f24bbcd7377f5c9a90d147253f69"

  url "https://github.com/builtby-win/bellhop/releases/download/v0.4.0/Bellhop.dmg",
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
