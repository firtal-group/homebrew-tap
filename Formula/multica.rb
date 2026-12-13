class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.126.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.126.0/multica-cli-1.126.0-darwin-arm64.tar.gz"
      sha256 "5bcc67aea46d373b379c9e9bf2a1448064ac3dfd9c5ec86043a32f93d1b538f7"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.126.0/multica-cli-1.126.0-darwin-amd64.tar.gz"
      sha256 "50a9fa53c4d8721657a17b90dab976d18dfebe28f2406a66b82f81160ea956b2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.126.0/multica-cli-1.126.0-linux-amd64.tar.gz"
      sha256 "09bc5472c16a6e3ea8399ed98ec51aa968970d02bc2787595e5e00c731cb958d"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.126.0/multica-cli-1.126.0-linux-arm64.tar.gz"
      sha256 "e42714bd6ac057643feb72a5a0ecfc56f2cb6bfba906be0d0cbfe6058a36a0cc"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
