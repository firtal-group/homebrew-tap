class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.126.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.126.1/multica-cli-1.126.1-darwin-arm64.tar.gz"
      sha256 "0308940d11cadd7f7900d1b80a9f6104e5addd592a619f834004c2dd87827827"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.126.1/multica-cli-1.126.1-darwin-amd64.tar.gz"
      sha256 "0fc182f465ed5697d4891d66c2765ef0836b5da3f649a71eb35c6abd2363652b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.126.1/multica-cli-1.126.1-linux-amd64.tar.gz"
      sha256 "7c11404de87bc12462e1fe5507bd7ec29eca09055a6062e481b704f855333762"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.126.1/multica-cli-1.126.1-linux-arm64.tar.gz"
      sha256 "6f3a8ce3cc99f9aa3755c3a8896ac48297af36afd1f909fbabac8b75f5d2cc7a"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
