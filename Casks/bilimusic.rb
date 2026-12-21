cask "bilimusic" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "46f38f1c9e40f9de69185742c619533bd00268bb0f0bd61a1bd321d6c6c0fc69",
         intel: "ef58b5712abbd6c82cc4635e8065e189503478ca4254e04af6a3f7744e95e6e9"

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
