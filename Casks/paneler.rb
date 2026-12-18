# Homebrew cask template. scripts/release.sh fills in 0.1.28 and 43d06c6e472c5c9cab127654837dacff6868796087d358329cc5cb76322dddd7
# and writes dist/paneler.rb, which each GitHub Release carries. The release
# workflow's tap job copies it to wkoutre/homebrew-tap as Casks/paneler.rb.
cask "paneler" do
  version "0.1.28"
  sha256 "43d06c6e472c5c9cab127654837dacff6868796087d358329cc5cb76322dddd7"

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
