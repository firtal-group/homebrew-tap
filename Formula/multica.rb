class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.124.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.124.0/multica-cli-1.124.0-darwin-arm64.tar.gz"
      sha256 "5af5de33fdf108266f7cbf9f7e004d96193328264c9aa78c964d703cb98e1262"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.124.0/multica-cli-1.124.0-darwin-amd64.tar.gz"
      sha256 "18f3076b94cdf0d9c20085adf96348d94fc9a48c382449ca1c5b461ed01a977b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.124.0/multica-cli-1.124.0-linux-amd64.tar.gz"
      sha256 "c2d874c9476cd3422658524f7217f4e134d427f44a2244d37984a199621412e9"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.124.0/multica-cli-1.124.0-linux-arm64.tar.gz"
      sha256 "4e8c5aed31c5c5ebea7df218426e372200ca04ceee0d4eedc924abbdef70a7df"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
