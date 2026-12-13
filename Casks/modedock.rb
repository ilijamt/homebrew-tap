cask "modedock" do
  version "0.4.0"
  sha256 "08358f12157a2cc7be56c27684633ddd90f9914840cbe9c2c668a78c9355f7a8"

  url "https://github.com/ilijamt/modedock/releases/download/v#{version}/ModeDock-#{version}.dmg"
  name "ModeDock"
  desc "Menu-bar controls for screens, brightness, profiles, Keep Awake and screenshots"
  homepage "https://modedock.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "ModeDock.app"

  zap trash: [
    "~/Library/Caches/com.matoski.modedock",
    "~/Library/HTTPStorages/com.matoski.modedock",
    "~/Library/Logs/ModeDock",
    "~/Library/Preferences/com.matoski.modedock.plist",
  ]
end
