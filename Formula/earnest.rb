class Earnest < Formula
  desc "Model checker for models written in TypeScript or Rust"
  homepage "https://earnest.cpeaustriajc.dev"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.4.1/earnest-darwin-arm64.tar.gz"
      sha256 "f81af72e2589cef4f775e7935442959775467842d50b3e0d0f369c9eadaecc2c"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.4.1/earnest-darwin-x64.tar.gz"
      sha256 "ef84ea2bcd5208a1b5e4028a4c7044c3e059e679a7c461d26b9092e36b37dee5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.4.1/earnest-linux-arm64-gnu.tar.gz"
      sha256 "1b8cec26184cbf5fdfb4ead0f25a3643af16cc19127d13340b75b1e75b3f2c1f"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.4.1/earnest-linux-x64-gnu.tar.gz"
      sha256 "741f0468446a910a2b217e337e5dcad698406f3042ec37b6722532997f76e66d"
    end
  end

  def install
    bin.install "earnest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnest --version")
  end
end
