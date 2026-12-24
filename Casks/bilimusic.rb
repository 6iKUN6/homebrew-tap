cask "bilimusic" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "0f8d2fbc5dcbe3ac3b53c034e5e661a0411d24deb03580d081ea164f64bb691b",
         intel: "33c848f6c4f69f1a465cd3f1fa6f25efbbcdcc7f1858cca7b76c5eab27113763"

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
