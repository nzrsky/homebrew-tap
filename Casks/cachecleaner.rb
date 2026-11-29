# Homebrew cask for CacheCleaner (full version).
# Lives in the nzrsky/homebrew-tap repository as Casks/cachecleaner.rb.
# After each release: bump `version`, paste sha256 printed by scripts/release.sh.
cask "cachecleaner" do
  version "1.1.1"
  sha256 "13b6ecf93601f8a3305226061b174b2d25ca571fe4336efbd3775eb2de423e08"

  url "https://cachecleaner.nazavtra.com/downloads/CacheCleaner-#{version}.dmg"
  name "CacheCleaner"
  desc "Finds and deletes developer junk: caches, build folders, runtimes"
  homepage "https://cachecleaner.nazavtra.com/"

  auto_updates true # ships with Sparkle
  depends_on macos: ">= :monterey"

  app "CacheCleaner.app"

  zap trash: [
    "~/Library/Preferences/vc.ptr.CacheCleaner.plist",
  ]
end
