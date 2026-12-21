cask "bilimusic" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.7"
  sha256 arm:   "1868ef09ad1e86f0383342d8d17cc6de44864026e7c337f56a5f93dd62b7e353",
         intel: "14ad922630991057d43ff5fe9fb78fd3bcf23e66ed6ca77510a48717cd447ff9"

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
