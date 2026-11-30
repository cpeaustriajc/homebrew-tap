class Earnest < Formula
  desc "Model checker for models written in TypeScript or Rust"
  homepage "https://earnest.cpeaustriajc.dev"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.2.1/earnest-darwin-arm64.tar.gz"
      sha256 "a96e6a737ee168a24f842b33d62285c4ea75a6682ad0817352e2e92a8f0027c9"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.2.1/earnest-darwin-x64.tar.gz"
      sha256 "b7684cc113f6a051106a88903eeb408b1ebb54f09e95a4a6e83f8a91aa3e1716"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.2.1/earnest-linux-arm64-gnu.tar.gz"
      sha256 "1cd30657cb7281596618b4075d27eb33e38fb1bc5d6130a06a12ac2d30693c37"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.2.1/earnest-linux-x64-gnu.tar.gz"
      sha256 "1ed38e364cb4b93d33c572ecdb3cd08334823aa354525cb4212a2bf191c93ea4"
    end
  end

  def install
    bin.install "earnest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnest --version")
  end
end
