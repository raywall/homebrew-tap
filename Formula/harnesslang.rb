class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.1"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.1/harness-darwin-arm64.tar.gz"
      sha256 "1193067f6a207d525b3b607b9444261ba3440815228b231ac249041f4c12af14"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.1/harness-darwin-amd64.tar.gz"
      sha256 "8203feb0f441a022a856836422cb2855f5035b58329666c4e7148a9d6d937f89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.1/harness-linux-arm64.tar.gz"
      sha256 "750d0a1b7975a901a0d38968cd2dd181dafcfc12160edd19e9d1099a1b336b7a"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.1/harness-linux-amd64.tar.gz"
      sha256 "e76a715af0dc1f227e0d2e50b031467a60b85a131450ed3d7ae32074d6f5898e"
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
