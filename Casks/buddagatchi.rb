cask "buddagatchi" do
  version "0.1.0"
  sha256 "aa28f11b676e94ee380c03f9dd4c24535bb4ac34de6c628ead2448f85289fa47"

  url "https://github.com/eschnei/buddagatchi/releases/download/v#{version}/Buddagatchi-#{version}-arm64.dmg"
  name "Buddagatchi"
  desc "Your Claude Code buddy living on your desktop as a tamagotchi"
  homepage "https://github.com/eschnei/buddagatchi"

  depends_on arch: :arm64

  app "Buddagatchi.app"

  zap trash: [
    "~/Library/Application Support/buddagatchi",
    "~/Library/Preferences/com.eschnei.buddagatchi.plist",
    "~/.desktop-buddy",
    "~/Library/LaunchAgents/com.ericschneider.desktopbuddy.fart.plist",
  ]
end
