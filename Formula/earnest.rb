class Earnest < Formula
  desc "Model checker for models written in TypeScript or Rust"
  homepage "https://earnest.cpeaustriajc.dev"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.4/earnest-darwin-arm64.tar.gz"
      sha256 "da53eee45e8496f02df762f50b4a5336694b7e6ff1b6720021259cae3fb23c7a"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.4/earnest-darwin-x64.tar.gz"
      sha256 "7863662cb73a6994aed9ee9ff27b7f5cf91a23d3d68af132b73b5bf4f32448cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.4/earnest-linux-arm64-gnu.tar.gz"
      sha256 "2b1b62b4aefa3b82f476bc217cd0b7162142c52562fbcea4488eb164fcc81664"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.4/earnest-linux-x64-gnu.tar.gz"
      sha256 "4f77eb305bff8deda5bba7d3093c9843f7eb2b71f597e1065435ac822afd7610"
    end
  end

  def install
    bin.install "earnest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnest --version")
  end
end
