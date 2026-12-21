cask "bilimusic" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "865bb21cee9e91d09a5dd6c67a24d61aa3378ac35183c8705fbb77e917198741",
         intel: "2ee025a76702d4712cbe8bd64e96ea11a9216728c8594a2fea5b93a709b85e4f"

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
