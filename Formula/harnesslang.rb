class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.6.0/harness-darwin-arm64.tar.gz"
      sha256 "30816bc24f862e88237b864a0f0eab6f56572fcea81305afcae1fc05779100d3"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.6.0/harness-darwin-amd64.tar.gz"
      sha256 "8bed0d04b2fabfe2a0a305f3f3acaf6806674ed429d8be368721100b386076ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.6.0/harness-linux-arm64.tar.gz"
      sha256 "05379c23c69855af4ff7386a3282ce3e89d73b462f5a3c085eab0ff706eb9418"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.6.0/harness-linux-amd64.tar.gz"
      sha256 "1092a3d567eb230bfdac2ff94da133f4e87413af15953c85e8129bdb3d9a9afa"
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
