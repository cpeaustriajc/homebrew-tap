class Earnest < Formula
  desc "Model checker for models written in TypeScript or Rust"
  homepage "https://earnest.cpeaustriajc.dev"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.0/earnest-darwin-arm64.tar.gz"
      sha256 "a4757ceb5cd5ff21556d7474fa50f4e6eecc765469fce61815e6a563f075f79a"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.0/earnest-darwin-x64.tar.gz"
      sha256 "ca9e6251a654b73838f064916fe4a35bc28e097dee64de0f763250e994f35d61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.0/earnest-linux-arm64-gnu.tar.gz"
      sha256 "4db60345cb2a683422f2a5e3c4b8236230ca0c32919c26278f85652b5b29b391"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.0/earnest-linux-x64-gnu.tar.gz"
      sha256 "14e7693f0f556fb49c3bec1c2a7a0f7fc83fe6d81d90eafa74b87118f7cc0e50"
    end
  end

  def install
    bin.install "earnest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnest --version")
  end
end
