# Homebrew cask template. scripts/release.sh fills in 0.1.14 and 582f4eb532faa219ebe660a35514d01489d9c54ed587e6bc93ac66c4abde75a6
# and writes dist/perch.rb, which each GitHub Release carries. The release
# workflow's tap job copies it to wkoutre/homebrew-tap as Casks/perch.rb.
cask "perch" do
  version "0.1.14"
  sha256 "582f4eb532faa219ebe660a35514d01489d9c54ed587e6bc93ac66c4abde75a6"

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
