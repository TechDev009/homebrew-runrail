# Written by Runrail's publish workflow for each release; edits here are replaced.
class Runrail < Formula
  desc "Local-first, verification-first harness for coding agents"
  homepage "https://github.com/TechDev009/runrail"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.5.0/runrail-0.5.0-darwin-arm64.tar.gz"
      sha256 "7713cffdec03dfe98efb8008540d20f1f8caf4a4f930350dcafcf0c056cc65bc"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.5.0/runrail-0.5.0-darwin-x64.tar.gz"
      sha256 "ae8ffd05cfd72d6f8cc02f671162b16261bc2d0e1e988df6f29473c2e6d743c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.5.0/runrail-0.5.0-linux-arm64.tar.gz"
      sha256 "c16bf6a8d2f20463f88d4a72a9fcc1b99e63ba28ec591478e83b788c51853cdc"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.5.0/runrail-0.5.0-linux-x64.tar.gz"
      sha256 "e76fb6b0e7b08679af74d433160b634804884a5a38da52836929706f5c0c2928"
    end
  end

  def install
    bin.install "runrail"
  end

  def caveats
    <<~EOS
      For Claude Code to ask before it uses a tool, Runrail needs Anthropic's Claude Agent SDK.
      This downloads it from npm, after asking you:
        runrail sdk install
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/runrail --version").strip
  end
end
