# Written by Runrail's publish workflow for each release; edits here are replaced.
class Runrail < Formula
  desc "Local-first, verification-first harness for coding agents"
  homepage "https://github.com/TechDev009/runrail"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.9.0/runrail-0.9.0-darwin-arm64.tar.gz"
      sha256 "e47d70aa303a8d4a3f9d0d645196bc6cc736a21cc0e575937e3127887df52560"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.9.0/runrail-0.9.0-darwin-x64.tar.gz"
      sha256 "000aec5ffb318bceaa627cdf0324f7fd5d4c4c64366ff62ca51bce924a3e078b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.9.0/runrail-0.9.0-linux-arm64.tar.gz"
      sha256 "ed6bf9090bfe5b1aceaa73fcec85f47bea3f55236fa0e287ae322d1e783af974"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.9.0/runrail-0.9.0-linux-x64.tar.gz"
      sha256 "6bc7285a06eb474d523b9d463e1da6e0c80498f8568a60e0d3f15ba30db488c7"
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
