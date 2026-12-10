# Homebrew cask template. scripts/release.sh fills in 0.1.21 and dfc8ff04589e86ccb0d35184896e265d74f5665778980db2a9bf2d4cc28f6f34
# and writes dist/paneler.rb, which each GitHub Release carries. The release
# workflow's tap job copies it to wkoutre/homebrew-tap as Casks/paneler.rb.
cask "paneler" do
  version "0.1.21"
  sha256 "dfc8ff04589e86ccb0d35184896e265d74f5665778980db2a9bf2d4cc28f6f34"

  url "https://github.com/wkoutre/paneler/releases/download/v#{version}/Paneler-#{version}.zip"
  name "Paneler"
  desc "Snaps windows to exact frames per display, with your own shortcuts and a CLI"
  homepage "https://github.com/wkoutre/paneler"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Paneler updates itself (Sparkle), so brew leaves it alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Paneler.app"
  binary "#{appdir}/Paneler.app/Contents/Helpers/paneler"

  uninstall quit: "com.wkoutre.perch"

  # Removes paneler.json from the standard settings folder. A sync folder you
  # chose yourself is left alone.
  zap trash: [
    "~/Library/Application Support/Paneler",
    "~/Library/Caches/com.wkoutre.perch",
    "~/Library/HTTPStorages/com.wkoutre.perch",
    "~/Library/Preferences/com.wkoutre.perch.plist",
  ]
end
