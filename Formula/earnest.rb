class Earnest < Formula
  desc "Model checker for models written in TypeScript or Rust"
  homepage "https://earnest.cpeaustriajc.dev"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.7/earnest-darwin-arm64.tar.gz"
      sha256 "0902723135515b7120da8d253c559bc256fdba99b6e0538af27f330050b5fcf2"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.7/earnest-darwin-x64.tar.gz"
      sha256 "4f3feaeb9438641fbdf9f70f142447cf8107e60679bb8681f281a4ccaeb89812"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.7/earnest-linux-arm64-gnu.tar.gz"
      sha256 "5c8b40a8ea3444036185f4371d3ef34b4d6717b5a024712fe5ea95c88e971e42"
    end
    on_intel do
      url "https://github.com/cpeaustriajc/earnest/releases/download/v0.3.7/earnest-linux-x64-gnu.tar.gz"
      sha256 "55cecdb00c64dd310a3423867439daf1ecaf426d2040e19841cea79a9a8ab7ea"
    end
  end

  def install
    bin.install "earnest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnest --version")
  end
end
