class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.4"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.4/harness-darwin-arm64.tar.gz"
      sha256 "7de77069e9e7610502a3b447753f6923b4fd9c0cb5acc46608c10b50ce836dfa"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.4/harness-darwin-amd64.tar.gz"
      sha256 "5df1dcd923612e4997cab4d91e56fc8344c67857a0b805de58943b2d344d3154"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.4/harness-linux-arm64.tar.gz"
      sha256 "b9f33cdcc7e606c62a09f7c6d4081901df14b2cba92c9b37bb3b8b6ec028496a"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.4/harness-linux-amd64.tar.gz"
      sha256 "7486473fcce8fd7851471c9cacf15c7992698090ea2129bddc518d1df162bc6b"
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
