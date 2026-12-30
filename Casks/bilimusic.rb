cask "bilimusic" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "a97c634de5b68a954c0baf98081de649590b18a90b3be083252e73b448193ef9",
         intel: "3213ab6a34f50e1d45c76864f1e79ed2e04b6f40decd39cb41763cef02f90468"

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
