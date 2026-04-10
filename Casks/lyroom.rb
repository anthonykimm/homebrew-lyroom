cask "lyroom" do
  version "1.2.20"
  sha256 "2ec331a4e31a2bf012ae452a4b22cb63c53ac37fb3c8e7db8030205bea86c7f6"

  url "https://github.com/anthonykimm/lyroom-releases/releases/download/v#{version}/Lyroom-#{version}.dmg"
  name "Lyroom"
  desc "Screen recorder with camera overlay"
  homepage "https://lyroom-nextjs.vercel.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: ">= :big_sur"

  app "Lyroom.app"

  # Strip the quarantine xattr Homebrew applies by default. Lyroom is ad-hoc
  # signed (no Apple Developer ID), so Gatekeeper would otherwise block the
  # first launch with "Lyroom can't be opened because Apple cannot check it
  # for malicious software." This mirrors what auto-update.ts does on
  # in-app updates (see `xattr -cr` in quitAndInstall).
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Lyroom.app"]
  end

  uninstall quit: "com.lyroom.app"

  zap trash: [
    "~/Library/Application Support/Lyroom",
    "~/Library/Preferences/com.lyroom.app.plist",
    "~/Library/Caches/com.lyroom.app",
    "~/Library/Logs/Lyroom",
    "~/Library/Saved Application State/com.lyroom.app.savedState",
  ]
end
