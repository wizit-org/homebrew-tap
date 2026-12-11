# The Homebrew cask of WizMac Explorer (DISTRIBUTING.md, *Homebrew*).
# Its home is the tap wizit-org/homebrew-tap: a copy of this file goes
# there as Casks/wizmac-explorer.rb. This one is the source, and
# tests/test_cask.py reads it against the app's own names.
cask "wizmac-explorer" do
  version "1.19.0"
  sha256 "35cb009418b4980de0b2e56dfe3f897998b2399facda211944cde56fbbfd2eca"

  url "https://github.com/wizit-org/wizmac-explorer-releases/releases/download/wizmac-explorer-#{version}/wizmac-explorer.dmg"
  name "WizMac Explorer"
  desc "File manager that works like Windows Explorer"
  homepage "https://wizmac-explorer.wizit.org/"

  livecheck do
    url "https://www.wizit.org/downloads/wizmac-release.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "wizmac-explorer.app"

  zap trash: [
    "~/Library/Application Support/wizmac-explorer",
    "~/Library/Logs/wizmac-explorer",
    "~/Library/Logs/wizmac-explorer-update.log",
    "~/Library/Preferences/com.wizmac.wizmac-explorer.plist",
  ]
end
