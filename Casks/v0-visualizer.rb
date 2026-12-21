# V0 Visualizer's Homebrew cask, in the tap that is the release repository
# itself (scripts/channels.mjs fills it; desktop.yml commits it there):
#
#   brew tap v0-visualizer/app https://github.com/V0-Visualizer/V0-Visualizer-App
#   brew install --cask v0-visualizer
cask "v0-visualizer" do
  version "0.12.13"
  sha256 "06a30dfb9c754c7301b9a158a971859ddab29c207e8eeac3d7efc173241fa6b6"

  url "https://github.com/V0-Visualizer/V0-Visualizer-App/releases/download/v#{version}/V0-Visualizer-#{version}-macOS-universal.dmg",
      verified: "github.com/V0-Visualizer/V0-Visualizer-App/"
  name "V0 Visualizer"
  desc "Your Last.fm listening, in a window of its own"
  homepage "https://v0visualizer.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "V0 Visualizer.app"

  zap trash: [
    "~/Library/Application Support/com.v0visualizer.desktop",
    "~/Library/Caches/com.v0visualizer.desktop",
    "~/Library/LaunchAgents/com.v0visualizer.desktop.plist",
    "~/Library/WebKit/com.v0visualizer.desktop",
  ]
end
