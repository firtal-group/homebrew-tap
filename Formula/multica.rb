class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.121.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.121.0/multica-cli-1.121.0-darwin-arm64.tar.gz"
      sha256 "09af74d3d455ba0885daedfcb098f4da1e738dc4f8779c9ec94a007028a9a529"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.121.0/multica-cli-1.121.0-darwin-amd64.tar.gz"
      sha256 "abd68d2ea894878e24192a0912c19617171c930654db94dd153c24dda1edccc5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.121.0/multica-cli-1.121.0-linux-amd64.tar.gz"
      sha256 "319c155c59fbef148505c01dff365423ffc1e5d1df736a321159241f6df2d49e"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.121.0/multica-cli-1.121.0-linux-arm64.tar.gz"
      sha256 "168b2763c53f2e5a9de266aa0bbce8d0a0e7639c90cffd7e70e433b5b453d0a0"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
