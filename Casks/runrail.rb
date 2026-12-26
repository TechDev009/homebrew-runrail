# Written by Runrail Desktop's publish workflow for each release; edits here are replaced.
cask "runrail" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "376c8a482aa67e2059c800e95f7f4c61f2187a281f264c8ac861bd9539f7b84b",
         intel: "10ec4c24ceaa90aa6ff742f206e550a98d6c44638e53662a1d3695041c5ef08a"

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
