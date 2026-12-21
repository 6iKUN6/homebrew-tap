cask "bilimusic" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "bf7a7b1950d990c4b17420e8c05deb71d30e96e142bd85a72405922128bfe362",
         intel: "d0b0744f663281a7270ae062ccbfc110134a56da39b27b9e1a1f4a53251cb6ab"

  url "https://github.com/6iKUN6/biliMusic/releases/download/v#{version}/BiliMusic_#{version}_#{arch}.dmg"
  name "BiliMusic"
  desc "Lightweight cross-platform Bilibili music player powered by Tauri v2 + React + Rust"
  homepage "https://github.com/6iKUN6/biliMusic"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "BiliMusic.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/BiliMusic.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.bilimusic.desktop",
    "~/Library/Caches/com.bilimusic.desktop",
    "~/Library/Preferences/com.bilimusic.desktop.plist",
    "~/Library/Saved Application State/com.bilimusic.desktop.savedState",
  ]
end
