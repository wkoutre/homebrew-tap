# Homebrew cask template. scripts/release.sh fills in 0.1.8 and f7f0a64c5d063e09f92ab8fb17d6406fee8280db2f28f63690bdbd8e6716e881
# and writes dist/perch.rb, which each GitHub Release carries. The release
# workflow's tap job copies it to wkoutre/homebrew-tap as Casks/perch.rb.
cask "perch" do
  version "0.1.8"
  sha256 "f7f0a64c5d063e09f92ab8fb17d6406fee8280db2f28f63690bdbd8e6716e881"

  url "https://github.com/wkoutre/perch/releases/download/v#{version}/Perch-#{version}.zip"
  name "Perch"
  desc "Snaps windows to exact frames per display, with your own shortcuts and a CLI"
  homepage "https://github.com/wkoutre/perch"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Perch updates itself (Sparkle), so brew leaves it alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Perch.app"
  binary "#{appdir}/Perch.app/Contents/Helpers/perch"

  uninstall quit: "com.wkoutre.perch"

  # Removes perch.json from the standard settings folder. A sync folder you
  # chose yourself is left alone.
  zap trash: [
    "~/Library/Application Support/Perch",
    "~/Library/Caches/com.wkoutre.perch",
    "~/Library/HTTPStorages/com.wkoutre.perch",
    "~/Library/Preferences/com.wkoutre.perch.plist",
  ]
end
