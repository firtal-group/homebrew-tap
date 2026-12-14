class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.127.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.1/multica-cli-1.127.1-darwin-arm64.tar.gz"
      sha256 "73bb2caa95ffd05f497128056f19559f42cb965fd1167c98eb5e02d4ead5a079"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.1/multica-cli-1.127.1-darwin-amd64.tar.gz"
      sha256 "215b9fd9a1825c38e85a271bfd97213d48b3dedebf78ffcd5e9514d1abb99dba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.1/multica-cli-1.127.1-linux-amd64.tar.gz"
      sha256 "8ab88fc764fb612813205139f34538455b759d9b3ad374c0419d143adf369b1b"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.1/multica-cli-1.127.1-linux-arm64.tar.gz"
      sha256 "8c0156a6039f7563e9c5a36c74831e554792ee11aea8e3ca9dece49afaa7558a"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
