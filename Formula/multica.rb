class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.127.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.2/multica-cli-1.127.2-darwin-arm64.tar.gz"
      sha256 "acfd57dd8b89f27fe8bf12580d14ff1d3b81cae3fc43278e78779775edb9eed9"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.2/multica-cli-1.127.2-darwin-amd64.tar.gz"
      sha256 "3fc138c3bd03765be82d65aec4598841bd87de33fa8c36996952fd7b4e2d91ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.2/multica-cli-1.127.2-linux-amd64.tar.gz"
      sha256 "4314ff06fe9b7c200d2b176e8897e450292e647e20863cf0401c7d66ce1bbbe6"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.127.2/multica-cli-1.127.2-linux-arm64.tar.gz"
      sha256 "c501d9bffc49dd942f01e24bf4f2884a73e4e6427d9561ec9563a8e8a1b135d1"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
