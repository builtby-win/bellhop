cask "bellhop" do
  version "0.6.0"
  sha256 "f93a3f2fdb76643ddb77d4c42eb20e1bfade02ca0f35de52021b9130d3d021e2"

  url "https://github.com/builtby-win/bellhop/releases/download/v0.6.0/Bellhop.dmg",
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
