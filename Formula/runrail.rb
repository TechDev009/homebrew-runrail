# Written by Runrail's publish workflow for each release; edits here are replaced.
class Runrail < Formula
  desc "Local-first, verification-first harness for coding agents"
  homepage "https://github.com/TechDev009/runrail"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.6.0/runrail-0.6.0-darwin-arm64.tar.gz"
      sha256 "add8617156d2dbaa4f83f461c30d1959a664911f2e6dd28f0158a334ba69dc9a"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.6.0/runrail-0.6.0-darwin-x64.tar.gz"
      sha256 "c3ef55c9bebd779c4ddbc1fe2435b7d82851ec20ffd88cdb7d9402879b46d895"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.6.0/runrail-0.6.0-linux-arm64.tar.gz"
      sha256 "4649fcabdd246f9fc232ca3c9a55fae213221cd857a517351c2bfa5329fc25be"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.6.0/runrail-0.6.0-linux-x64.tar.gz"
      sha256 "b6673f052362f6db72df725c1233e8295945d722dc457988b44062c6526eaaa8"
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
