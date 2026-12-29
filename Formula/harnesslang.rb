class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.7"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.7/harness-darwin-arm64.tar.gz"
      sha256 "d1f0e93aa0a9242e459417250470fee1cbc6dc7feccd6d172da6133eebeb1bd9"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.7/harness-darwin-amd64.tar.gz"
      sha256 "4be244a0441fcac24a330b212476cb225727ea966bba167fd0037ab9be3784a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.7/harness-linux-arm64.tar.gz"
      sha256 "73e0827b6d8b99d7859808db4c19fc013df0e3b93f93fcfcbd03a9c5963b668a"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.7/harness-linux-amd64.tar.gz"
      sha256 "ea3363f222ca04688b71c1920fbf0a8f5135d22bf727a10b1baf8b32abdceaf1"
    end
  end

  depends_on "go"

  def install
    bin.install "harness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/harness version")
    system bin/"harness", "init", "demo"
    system bin/"harness", "check", "demo/main.hl"
  end
end
