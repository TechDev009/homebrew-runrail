# Written by Runrail Desktop's publish workflow for each release; edits here are replaced.
cask "runrail" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "60a769550a36d76bee2a480693ea87d15bfcd0959ad32c972192f2e2cd3981c4",
         intel: "47222a25902ba9a8e581d511df81c19cf9f5282199bf15d5f41f51e28486d285"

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
