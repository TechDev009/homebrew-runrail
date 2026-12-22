# Written by Runrail Desktop's publish workflow for each release; edits here are replaced.
cask "runrail" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "d8f954e301ff30f7abc765f42c881cafab6286b4baf873c1196bc24f3a9d5cd8",
         intel: "6a914b96a66cf4dc7db27ec1029df0790e11a3da343526c9c398d162c84d8eb9"

  url "https://github.com/TechDev009/runrail-desktop/releases/download/v#{version}/Runrail_#{version}_#{arch}.dmg"
  name "Runrail"
  desc "Desktop app for supervised local coding agents"
  homepage "https://github.com/TechDev009/runrail-desktop"

  # The app updates itself from signed GitHub releases, when you ask it to.
  auto_updates true
  depends_on macos: :ventura

  app "Runrail.app"

  uninstall launchctl: "com.runrail.desktop.wake"

  zap trash: [
    "~/Library/Application Support/com.runrail.desktop",
    "~/Library/Caches/com.runrail.desktop",
    "~/Library/Preferences/com.runrail.desktop.plist",
    "~/Library/Saved Application State/com.runrail.desktop.savedState",
    "~/Library/WebKit/com.runrail.desktop",
  ]
end
