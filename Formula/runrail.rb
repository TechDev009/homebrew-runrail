# Written by Runrail's publish workflow for each release; edits here are replaced.
class Runrail < Formula
  desc "Local-first, verification-first harness for coding agents"
  homepage "https://github.com/TechDev009/runrail"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.3.0/runrail-0.3.0-darwin-arm64.tar.gz"
      sha256 "4dde94422c19e6cea8904c4cc5e9adcbeca7616099aece5158ed76ec8739fea2"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.3.0/runrail-0.3.0-darwin-x64.tar.gz"
      sha256 "61cf02899beb0efbf07f2893ba66b9cbcdbd0901c5c1291ac0b0fe44412adf10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TechDev009/runrail/releases/download/v0.3.0/runrail-0.3.0-linux-arm64.tar.gz"
      sha256 "a7bc962a37e2780f7b02ba1b23ca64d971d66827322e42676e477b538314e07a"
    end
    on_intel do
      url "https://github.com/TechDev009/runrail/releases/download/v0.3.0/runrail-0.3.0-linux-x64.tar.gz"
      sha256 "d956fe43e3d839b7c0df08683d363e01eec91fa40622198ef1e34c56605750f1"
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
