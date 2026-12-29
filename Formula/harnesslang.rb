class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.0/harness-darwin-arm64.tar.gz"
      sha256 "eeef1d2a3f0038ffe59bf2618a0be1ab8d204026e0dc7a8d34e991eaf12263c8"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.0/harness-darwin-amd64.tar.gz"
      sha256 "72d9fa6141f3e6492e1498ea8e68ff1bc1e2c1bb4b75da1a9c9f1367f741d818"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.0/harness-linux-arm64.tar.gz"
      sha256 "b1fb6cd4ea8c8f9c45ffad1ea2fd516bbdbdc464f7a488837aaa4bee8a4a219e"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.0/harness-linux-amd64.tar.gz"
      sha256 "13c2c5b313a6d45e27513dc1e265533b2bc3671381e8148d035c1e425a36a81d"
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
