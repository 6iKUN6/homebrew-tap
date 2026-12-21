cask "bilimusic" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "b724a63639883b486d90766db8e210719ae8e8e429deaaa10bafb1d3bb547d07",
         intel: "25961595c611c37a2a08de43d2a17a87be429d83842b37fcf92f5e0d2e8afea7"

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
