cask "atoll" do
  version "1.0.0"
  sha256 "41809fb0844a3b5837e01e50e71bd7ce3431dd61ca72e2ce3dc94d3bbd1cc34c"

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
