cask "bilimusic" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.6"
  sha256 arm:   "7739dd94b1dd4d50c3ac67b90a678079476978f6c7113dffb3906aaaf7efc6db",
         intel: "18482c9e7dbbede6fc2a4ae4888ef9d6c78d6d5a755f9d030bfe5131c08f8d02"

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
