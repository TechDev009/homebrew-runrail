# Written by Runrail's publish workflow for each release; edits here are replaced.
class Runrail < Formula
  desc "Local-first, verification-first harness for coding agents"
  homepage "https://github.com/TechDev009/runrail"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.4.0/runrail-0.4.0-darwin-arm64.tar.gz"
      sha256 "a362be2f9b356f69ebb276747064251e3a74393bc6c065a302a933c3b811b762"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.4.0/runrail-0.4.0-darwin-x64.tar.gz"
      sha256 "c1dd15ccf6aa10f462339afd1dc14559fb43ad05b0963febeeb2b8e7ff1658b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.4.0/runrail-0.4.0-linux-arm64.tar.gz"
      sha256 "a449dfbec38e12af4a90156a109093ce7a3f4d68e0ca48e5e4283683989d0bd7"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.4.0/runrail-0.4.0-linux-x64.tar.gz"
      sha256 "119b89654dd50b1ca4d286c725d50ff60e9f59e0ab817288a0cad2122eb589fd"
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
