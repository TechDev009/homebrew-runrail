# Written by Runrail's publish workflow for each release; edits here are replaced.
class Runrail < Formula
  desc "Local-first, verification-first harness for coding agents"
  homepage "https://github.com/TechDev009/runrail"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.4.1/runrail-0.4.1-darwin-arm64.tar.gz"
      sha256 "2e606abce2a0e435088c7d7bf669a1c4c7430cd6a15e3709ba5553ae0e73ff7d"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.4.1/runrail-0.4.1-darwin-x64.tar.gz"
      sha256 "3acfd904db8c5c0067a256c4660a504b4e3e16dbb95e2bcf469b36fea2c4c9b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.4.1/runrail-0.4.1-linux-arm64.tar.gz"
      sha256 "65cfdf35a9e62a57fe1b4db2d4e0069caa27ec7cac223e8e80bc81f12e0193e4"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.4.1/runrail-0.4.1-linux-x64.tar.gz"
      sha256 "3f3095a32cf9214e1be254392bfd39d1c36d2489bddbeae67ad7731f63e99cba"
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
