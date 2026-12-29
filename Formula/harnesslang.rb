class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.6"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.6/harness-darwin-arm64.tar.gz"
      sha256 "bf40a1298c5b682d86d5893f18d021b4a4dd9c39ae2e0482842ea87bf9fdd39e"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.6/harness-darwin-amd64.tar.gz"
      sha256 "355c4a316b819c902c80c91043ecebc7053824bf434f6cbf877fb1de58be836b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.6/harness-linux-arm64.tar.gz"
      sha256 "7d029be37ad7f7550be4e0b4e09706d7447e4b68716f721fb3693a6c9fca8d16"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.6/harness-linux-amd64.tar.gz"
      sha256 "125e0de19f21a085c56a2c274d37cfdf1d894837c668359bc9fd5cb75add0fff"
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
