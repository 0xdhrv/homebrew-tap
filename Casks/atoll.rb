cask "atoll" do
  version "1.1.0"
  sha256 "8f1a8d24540a585f41697055b5958706e6adbbfe24f1e28d44a4dd42fea8e5da"

  url "https://github.com/0xdhrv/atoll-wallpaper/releases/download/v#{version}/Atoll.dmg"
  name "Atoll"
  desc "Live wallpaper that grows land around your desktop icons"
  homepage "https://atoll.dhrv.pw/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Atoll.app"

  uninstall quit: "app.atoll.Atoll"

  zap trash: [
    "~/Library/Application Support/Atoll",
    "~/Library/Preferences/app.atoll.Atoll.plist",
  ]
end
