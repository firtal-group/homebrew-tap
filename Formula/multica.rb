class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.116.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.116.0/multica-cli-1.116.0-darwin-arm64.tar.gz"
      sha256 "f53721083f0a86f2f7a79976a7fec24b1c61c5a0eac02a89f365b355cf7ce8a9"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.116.0/multica-cli-1.116.0-darwin-amd64.tar.gz"
      sha256 "19025d420f81fb439e0ff079ce0196a997c2d43b328dbcb492694d76e169eda6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.116.0/multica-cli-1.116.0-linux-amd64.tar.gz"
      sha256 "098a906f6675c3773931e2c249dc013d941d8a0bdacd34cbd8eea6cfc8dd310b"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.116.0/multica-cli-1.116.0-linux-arm64.tar.gz"
      sha256 "c57fee7242630453fcbcd593732ee5efbaf050044fffc76c65ac0b9ede741e18"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
