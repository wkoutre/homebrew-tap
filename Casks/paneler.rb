# Homebrew cask template. scripts/release.sh fills in 0.1.26 and ca6f44dabd05e846427bd8921556bbe8249518f61595e8640929a55f0c0deb71
# and writes dist/paneler.rb, which each GitHub Release carries. The release
# workflow's tap job copies it to wkoutre/homebrew-tap as Casks/paneler.rb.
cask "paneler" do
  version "0.1.26"
  sha256 "ca6f44dabd05e846427bd8921556bbe8249518f61595e8640929a55f0c0deb71"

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
