cask "mirall" do
  arch arm: "arm64", intel: "x64"

  version "1.15.0"
  sha256 arm:   "cbb00051a418b0845dc9538a71f86e30843c22829296c383820035d3525419ee",
         intel: "55a5ed62b9e8d2f5abf23ba27f948a93db87a8a1307243a5f297ea1350147f64"

  url "https://github.com/ok/mirall/releases/download/v#{version}/Mirall-#{version}-mac-#{arch}.dmg"
  name "Mirall"
  desc "Peer-to-peer large file transfer, end-to-end encrypted"
  homepage "https://mirall.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Mirall.app"

  zap trash: [
    "~/Library/Application Support/Mirall",
    "~/Library/Caches/com.mirall.app",
    "~/Library/HTTPStorages/com.mirall.app",
    "~/Library/Preferences/com.mirall.app.plist",
    "~/Library/Saved Application State/com.mirall.app.savedState",
  ]
end
