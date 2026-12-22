# Written by Runrail's publish workflow for each release; edits here are replaced.
class Runrail < Formula
  desc "Local-first, verification-first harness for coding agents"
  homepage "https://github.com/TechDev009/runrail"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.8.0/runrail-0.8.0-darwin-arm64.tar.gz"
      sha256 "f57f7c029e63092932dfe6ffc00cd6b14cb1030fc1f850aad897ae2605717797"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.8.0/runrail-0.8.0-darwin-x64.tar.gz"
      sha256 "676118a23c2d0782854541be2d5de4b8f6744ad60085cf6b6bd65070fd013364"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.8.0/runrail-0.8.0-linux-arm64.tar.gz"
      sha256 "344f4af35a03e874afc07f810a3b2b9e095a36a8240959d2574d7aaf5c157f23"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.8.0/runrail-0.8.0-linux-x64.tar.gz"
      sha256 "3864a165252f648610a7df94cdd12c23decb3cf3117b777898495b61301470c3"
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
