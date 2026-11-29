# Homebrew cask for CacheCleaner (full version).
# Lives in the nzrsky/homebrew-tap repository as Casks/cachecleaner.rb.
# After each release: bump `version`, paste sha256 printed by scripts/release.sh.
cask "cachecleaner" do
  version "1.1.2"
  sha256 "f6abab4f218c2fa2b7c2ec897a5bce1955abd5b9ba4e2696f855083da422623b"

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
