# Written by Runrail's publish workflow for each release; edits here are replaced.
class Runrail < Formula
  desc "Local-first, verification-first harness for coding agents"
  homepage "https://github.com/TechDev009/runrail"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.7.0/runrail-0.7.0-darwin-arm64.tar.gz"
      sha256 "40eaf4a12109e717aafb41a841647a264f27ba5ef628edab84d0fa27dec56077"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.7.0/runrail-0.7.0-darwin-x64.tar.gz"
      sha256 "7a0fc1331ce6f87f063f281c243ee9f008bade86e7c704429e3a6c7c09288b65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.7.0/runrail-0.7.0-linux-arm64.tar.gz"
      sha256 "f6b3e0b0f5f2e6376878cee35f977dd4dee71016874cf8bd5d184c6b6e51cf3e"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.7.0/runrail-0.7.0-linux-x64.tar.gz"
      sha256 "1924c64baf4faa4d9752a49f1035747cb6d623b1621f1c2db6a3107b2a249b03"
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
