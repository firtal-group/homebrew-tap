class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.117.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.117.0/multica-cli-1.117.0-darwin-arm64.tar.gz"
      sha256 "d466974b3cb6f24c81e3e6af3153215e66e25607437f8720cd12a3b6438aa04e"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.117.0/multica-cli-1.117.0-darwin-amd64.tar.gz"
      sha256 "796e8498226f440516616547d7697e5e4609af07d0819066983e51358ebc1596"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.117.0/multica-cli-1.117.0-linux-amd64.tar.gz"
      sha256 "86172dca0c243ca0b885db68903be57d2efcd67b6c4d59bca728724061a61619"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.117.0/multica-cli-1.117.0-linux-arm64.tar.gz"
      sha256 "0e739433d1513f497804d608028d702c40da17ab2565449d77255e2b8d1eba3f"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
