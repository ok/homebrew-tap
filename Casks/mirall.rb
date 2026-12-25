cask "mirall" do
  arch arm: "arm64", intel: "x64"

  version "1.16.0"
  sha256 arm:   "f19bb3046fe6c7abb6bfa56793cf49177adfb02a7f7b9bfb8dd800fe8fb9273d",
         intel: "c21e7fda4c4c28baceb1b85104ebb3da769b23a2bc47e9980e64345668eec67e"

  url "https://github.com/ok/mirall/releases/download/v#{version}/Mirall-#{version}-mac-#{arch}.dmg"
  name "Mirall"
  desc "Peer-to-peer large file transfer, end-to-end encrypted"
  homepage "https://mirall.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Mirall.app"

  zap trash: [
    "~/Library/Application Support/Mirall",
    "~/Library/Caches/com.mirall.app",
    "~/Library/HTTPStorages/com.mirall.app",
    "~/Library/Preferences/com.mirall.app.plist",
    "~/Library/Saved Application State/com.mirall.app.savedState",
  ]
end
