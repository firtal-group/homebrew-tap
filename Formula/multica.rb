class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.127.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.0/multica-cli-1.127.0-darwin-arm64.tar.gz"
      sha256 "e7c1f1f32c3f50e8671e0277ccd9303d8cd4ca26381f45f1a7ada98f259a10a4"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.0/multica-cli-1.127.0-darwin-amd64.tar.gz"
      sha256 "81aafcb960059691c1a9b6dbde14ff5f2a79c4182352d99d9187a74b762efe63"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.0/multica-cli-1.127.0-linux-amd64.tar.gz"
      sha256 "fcd7b1a5c08ccbec91ed5bbb3d4be6b0f25897eaa2c22bf1345a4441cdf76ac2"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.0/multica-cli-1.127.0-linux-arm64.tar.gz"
      sha256 "db8589f8e30d40de014ddecf92451b33fb967cc3fa654a1a6202a66214e8dd9d"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
