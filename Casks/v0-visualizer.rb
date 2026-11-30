# V0 Visualizer's Homebrew cask, in the tap that is the release repository
# itself (scripts/channels.mjs fills it; desktop.yml commits it there):
#
#   brew tap v0-visualizer/app https://github.com/V0-Visualizer/V0-Visualizer-App
#   brew install --cask v0-visualizer
cask "v0-visualizer" do
  version "0.12.6"
  sha256 "cac50984f2682e325ebc05d4b47b83c3941a2575218424027b829e3fab62fa3e"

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
