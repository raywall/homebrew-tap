class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.5.0/harness-darwin-arm64.tar.gz"
      sha256 "e6d36fe852aeb6969ea812dbac59fd3b8b9734cdaf59f21f47a100bc3f43af27"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.5.0/harness-darwin-amd64.tar.gz"
      sha256 "f72a343a191b7f3f650fcf088285cbe4193349549c6b2968f01ab8a2658a999a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.5.0/harness-linux-arm64.tar.gz"
      sha256 "4d6b8b412e202e714f971b58c9ddd3083f67a36cdba6e59725758f6e693c6566"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.5.0/harness-linux-amd64.tar.gz"
      sha256 "c6d3f2bd527ead01b02563dbb141505d8589c98ccac1c7fd429e7c9bd000b6b1"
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
