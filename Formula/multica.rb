class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.125.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.125.0/multica-cli-1.125.0-darwin-arm64.tar.gz"
      sha256 "3a44ace08d2cc7c12872646be262d86aac4e1fa7e759604cb2d4f60575c2fa6d"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.125.0/multica-cli-1.125.0-darwin-amd64.tar.gz"
      sha256 "914805ea3afc5f0f05a20f7ee0223aeffda0b1dc1db062ba264201b4e7567ee8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.125.0/multica-cli-1.125.0-linux-amd64.tar.gz"
      sha256 "b40ea08bd3f0f6a262537f098be13dd730adcaf57de36d6eb35f0a1146dcc17b"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.125.0/multica-cli-1.125.0-linux-arm64.tar.gz"
      sha256 "b9471b12fa0d215b2115b9dba2beb5261527295bdd029b85872d4a7cf0e33a3d"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
