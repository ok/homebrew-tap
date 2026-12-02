cask "mirall" do
  arch arm: "arm64", intel: "x64"

  version "1.14.0"
  sha256 arm:   "f8fb7c3a6ed86120d2d2db1ef1c08ccdb1a899bf71729ce87b62d508a33a3bec",
         intel: "340f10ab0dacfd2f21130e6d131b36b55043abbd1efcc6a80e480441a71de2e8"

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
