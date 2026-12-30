class Harnesslang < Formula
  desc "Build and run AI agents with HarnessLang"
  homepage "https://raywall.github.io/harness-lang/"
  version "0.7.8"

  on_macos do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.8/harness-darwin-arm64.tar.gz"
      sha256 "8fea454b0390ce618fb9798ce037e553fb2bd35865b721f63e669df042ff77ee"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.8/harness-darwin-amd64.tar.gz"
      sha256 "95c5c472cf6936e0904ddcfc3ead9f92cad7cdc30cf24ade318ffa99c59b05c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.8/harness-linux-arm64.tar.gz"
      sha256 "7989ba8a6a6733eac2b86382db4ccf98fffba9f52bdd17cd247834a096dd1911"
    end

    on_intel do
      url "https://github.com/raywall/homebrew-tap/releases/download/v0.7.8/harness-linux-amd64.tar.gz"
      sha256 "c7c1417c2a93f73fb5d43988ec781bce0559436964e66adcbf538249c36786bc"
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
