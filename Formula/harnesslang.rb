class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.3"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.3/harness-darwin-arm64.tar.gz"
      sha256 "4c7b67bb64be29f5bb58a2419ff0ca47ab48d48e24e1e425e2bc7549d85f8eb0"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.3/harness-darwin-amd64.tar.gz"
      sha256 "f5d9133bed4280373e65de76dec3f1d498cd4a3c80484011cb3b1c061a7f6056"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.3/harness-linux-arm64.tar.gz"
      sha256 "a7046c40b4ed65ae04b45bf7ea939a6f96fa61c37de831e68743d8c79c29edd4"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.3/harness-linux-amd64.tar.gz"
      sha256 "bf369edf66e6b099fb4198a003ad746c614a501fcf0734255fd4cf1508dd0cea"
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
