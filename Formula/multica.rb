class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.114.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.114.0/multica-cli-1.114.0-darwin-arm64.tar.gz"
      sha256 "31f05e0d71ceeb92bec8418f749ad4cb17bc6230c1a90544867ea776218a8678"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.114.0/multica-cli-1.114.0-darwin-amd64.tar.gz"
      sha256 "1d300cb0861ae6bc1d5c315d828a9287347b93fa44f5f13d3b2bca14b844ff94"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.114.0/multica-cli-1.114.0-linux-amd64.tar.gz"
      sha256 "d0b588c002377222649081f1edf32ce3f27a304a81c8d68b277b661f1292104d"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.114.0/multica-cli-1.114.0-linux-arm64.tar.gz"
      sha256 "b05f026abe26dd593caa01357d15fa7bc7971409fdd1b62526cb5e61047b598f"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
