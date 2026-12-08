# Homebrew cask template. scripts/release.sh fills in 0.1.17 and 214df88261bd69993eec85e3aaa2d4abfc472a2b08bb204a64496e05743f1aad
# and writes dist/paneler.rb, which each GitHub Release carries. The release
# workflow's tap job copies it to wkoutre/homebrew-tap as Casks/paneler.rb.
cask "paneler" do
  version "0.1.17"
  sha256 "214df88261bd69993eec85e3aaa2d4abfc472a2b08bb204a64496e05743f1aad"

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
