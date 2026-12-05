class Earnest < Formula
  desc "Model checker for models written in TypeScript or Rust"
  homepage "https://earnest.cpeaustriajc.dev"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.9/earnest-darwin-arm64.tar.gz"
      sha256 "e19f754f4e1fc06d1fc6107ada3517c4a690523d3dfca97f84f78d525c67dc42"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.9/earnest-darwin-x64.tar.gz"
      sha256 "09ab809fa81ca2c474085bf377481e0fecf2e9744c7d124e6b158d8460dd16c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.9/earnest-linux-arm64-gnu.tar.gz"
      sha256 "ca72ec62691f121a7c7ad086d64d847c05a3fd81d17af21249c414d0c0d6d73d"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.9/earnest-linux-x64-gnu.tar.gz"
      sha256 "a3a2a6dba8c71b43a2c4a5df768a039356195dc7a98b73279f4157c438ad71db"
    end
  end

  def install
    bin.install "earnest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnest --version")
  end
end
