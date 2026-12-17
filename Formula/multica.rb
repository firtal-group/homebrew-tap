class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.128.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.128.1/multica-cli-1.128.1-darwin-arm64.tar.gz"
      sha256 "fd2c22340882f1835805c4d4f570df734f29f972438b6baf046b2184db31680c"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.128.1/multica-cli-1.128.1-darwin-amd64.tar.gz"
      sha256 "33b0ef4566a317a7d267a4c3c5e7431d3a9b789c489fbb17e29546aac262e297"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.128.1/multica-cli-1.128.1-linux-amd64.tar.gz"
      sha256 "6acb1091fd1195ecffeb57853b9935e419466a0965bffafe67dc809ae4cdc94f"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.128.1/multica-cli-1.128.1-linux-arm64.tar.gz"
      sha256 "be96970034f37c869adcade7bbc838b0c6504ad0bff0028561bd3dedac51f190"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
