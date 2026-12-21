cask "bellhop" do
  version "0.3.7"
  sha256 "73d6bcde8448cb2aeba4dc923e4185f7a3ef2fa7b81f0c2a5cd8bf63c1611ff6"

  url "https://github.com/builtby-win/bellhop/releases/download/v0.3.7/Bellhop.dmg",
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
