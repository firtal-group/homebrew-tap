class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.123.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.123.0/multica-cli-1.123.0-darwin-arm64.tar.gz"
      sha256 "9f9d385edc62ec67c7352b367739546f4b7db2fadbf867f515c8a50f617302bc"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.123.0/multica-cli-1.123.0-darwin-amd64.tar.gz"
      sha256 "80d068083a24e0d40cf4d61b280259635e0e616e22f527ceec239aaed6d9ac3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.123.0/multica-cli-1.123.0-linux-amd64.tar.gz"
      sha256 "39dd06c103f8a9497f56364453aaec90180c54bda3a9462084c0f5912130aae1"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.123.0/multica-cli-1.123.0-linux-arm64.tar.gz"
      sha256 "664596328dc3913368fa5a280334eb0790604302b090541d7f595e97624e3461"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
