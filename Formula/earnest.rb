class Earnest < Formula
  desc "Model checker for models written in TypeScript or Rust"
  homepage "https://earnest.cpeaustriajc.dev"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.6/earnest-darwin-arm64.tar.gz"
      sha256 "70b503cb286cc985a472687618e8f0a5535cf1110b54739654ffcce47401cc19"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.6/earnest-darwin-x64.tar.gz"
      sha256 "a3f8531ae535953827925f72fed4858434757d168fc17b73b6567422c9297293"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.6/earnest-linux-arm64-gnu.tar.gz"
      sha256 "0f90cab2ebc7b756273ad531e777b1e12d3f519fdccbeeed0052936b8b139fde"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.6/earnest-linux-x64-gnu.tar.gz"
      sha256 "da2bad322d1c76bb4568b904640486e8f24e998ffe46f114ee25c1c8a23b2874"
    end
  end

  def install
    bin.install "earnest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnest --version")
  end
end
