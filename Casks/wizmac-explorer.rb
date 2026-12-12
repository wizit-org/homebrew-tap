# The Homebrew cask of WizMac Explorer (DISTRIBUTING.md, *Homebrew*).
# Its home is the tap wizit-org/homebrew-tap: a copy of this file goes
# there as Casks/wizmac-explorer.rb. This one is the source, and
# tests/test_cask.py reads it against the app's own names.
cask "wizmac-explorer" do
  version "1.20.0"
  sha256 "f4c2ea9d768512d356134097f7862de840cf82879446a3f413273dd68af153f1"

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
