class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.9"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.9/harness-darwin-arm64.tar.gz"
      sha256 "fc30fe62952d0a31acfb69e9bf2f53e94e9e172170045c32de5bc9baffd8577a"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.9/harness-darwin-amd64.tar.gz"
      sha256 "aeffccfaa5970bc693a859cddb61d86a372931c5373aab2d52deffe25ba013c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.9/harness-linux-arm64.tar.gz"
      sha256 "dd24ae4dd725d6bb2e8a254cc523979e733ae9cea316ae19b3db77529e816cfc"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.9/harness-linux-amd64.tar.gz"
      sha256 "72c323a74bb3c7ef32a10e838a03d7edcde1e667e9ef6c6188046573e914c5b9"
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
