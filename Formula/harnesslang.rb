class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.5"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.5/harness-darwin-arm64.tar.gz"
      sha256 "26c83fa659b8e413844dddbc354ac8cf450c5e07bab6473bb127239452d6df5f"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.5/harness-darwin-amd64.tar.gz"
      sha256 "a5923e635cf13235ae9fe73badfc6fbd4ca23f465cae4c2fd7158f5594b15bb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.5/harness-linux-arm64.tar.gz"
      sha256 "1e6ea19cc742e17095f7afdda13ad4ab69ffae203e0c5e22c705cf7f076aefcc"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.5/harness-linux-amd64.tar.gz"
      sha256 "48787fc3d3d9042e2e25a0023467dd62217d73f7c3b4c3d716ed022b217a2a7f"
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
