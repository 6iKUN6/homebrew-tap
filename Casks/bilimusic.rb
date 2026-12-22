cask "bilimusic" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "743b1ee2560ce044646e07c7a8e23cfae7b6593fa2b95df214148e74f2955107",
         intel: "4980da105a76cdbb3b5fc3956b798f57f23636bb77048532564d7cbb72c95b7e"

  url "https://github.com/6iKUN6/biliMusic/releases/download/v#{version}/BiliMusic_#{version}_#{arch}.dmg"
  name "BiliMusic"
  desc "Lightweight cross-platform Bilibili music player powered by Tauri v2 + React + Rust"
  homepage "https://github.com/6iKUN6/biliMusic"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "BiliMusic.app"

  zap trash: [
    "~/Library/Application Support/com.bilimusic.desktop",
    "~/Library/Caches/com.bilimusic.desktop",
    "~/Library/Preferences/com.bilimusic.desktop.plist",
    "~/Library/Saved Application State/com.bilimusic.desktop.savedState",
  ]
end
