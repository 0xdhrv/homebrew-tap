cask "atoll" do
  version "1.3.0"
  sha256 "59b37289a2278679ea6ba637f9432feaedae5c1a754e184bb356bd221b7c1033"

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
