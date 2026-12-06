class Earnest < Formula
  desc "Model checker for models written in TypeScript or Rust"
  homepage "https://earnest.cpeaustriajc.dev"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.4.0/earnest-darwin-arm64.tar.gz"
      sha256 "a6222d0c6964f3c7d62e20e9d5efb5b34adfdd9484c56d52c64020d285987c1b"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.4.0/earnest-darwin-x64.tar.gz"
      sha256 "9a154f00e4dfb5dd1f5835e8007f24fd87d0556e07077281ff1f6f824e3ea765"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.4.0/earnest-linux-arm64-gnu.tar.gz"
      sha256 "9a12cc57b780a21693bdc02f520967326965b98760d294d6de4be420eb4cd4d6"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.4.0/earnest-linux-x64-gnu.tar.gz"
      sha256 "1bb07d2fd744893a001a7607052e3406323fcadd12c99f5b7b52618e148f916b"
    end
  end

  def install
    bin.install "earnest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnest --version")
  end
end
