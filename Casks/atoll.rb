cask "atoll" do
  version "1.2.0"
  sha256 "cca429e5ce50a7f2df7016b6914bfaf53b993829fab7fb2a6bab908b6c1e6287"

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
