class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.116.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.116.1/multica-cli-1.116.1-darwin-arm64.tar.gz"
      sha256 "80e81739758ad68bef9e9d467b5fbeffe9c8122ac436f3b6a75ca48d0d696d4f"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.116.1/multica-cli-1.116.1-darwin-amd64.tar.gz"
      sha256 "53aa3791799b907bacc9e8fede76bfc19d65acd6311b1c2e10c5b382f4361dd5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.116.1/multica-cli-1.116.1-linux-amd64.tar.gz"
      sha256 "6c6b984821743900ed073c68b0544aaf10653c42a05a9a369cc5b617b06b84ae"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.116.1/multica-cli-1.116.1-linux-arm64.tar.gz"
      sha256 "ccb1bf982b7a0b8d198c1cf8b82456fc55489aaae02cfe58a6c67c5644433591"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
