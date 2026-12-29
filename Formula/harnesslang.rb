class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.2"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.2/harness-darwin-arm64.tar.gz"
      sha256 "8062219c772c6331842ad6f3306390c614fad5dd2a965fa2b5408cf37baa7fcd"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.2/harness-darwin-amd64.tar.gz"
      sha256 "74b13b0b92b59dc3ea1a456cb5e1a6d824155333487d639dd861ae67f24f86d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.2/harness-linux-arm64.tar.gz"
      sha256 "151b85b100a454e1720d5bf2bc90fba174501eca3f55c40b5c9d08108ff35fab"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.2/harness-linux-amd64.tar.gz"
      sha256 "1dc9f6750a6de1cfad5db044b8b1e741e79867b22425e4518e98343fe1f24fee"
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
