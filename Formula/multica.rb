class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.113.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.113.0/multica-cli-1.113.0-darwin-arm64.tar.gz"
      sha256 "a8542779245d3ce3248927b8a0cc92571f7aa9bcc7e0a88554fab2d33220887b"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.113.0/multica-cli-1.113.0-darwin-amd64.tar.gz"
      sha256 "13ab84ec3a18f4fe4c02b6f535817d801633e9e8939c3db8725e4e0572b46264"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.113.0/multica-cli-1.113.0-linux-amd64.tar.gz"
      sha256 "6d224a9284649042a5dbb3a2a0c2d5a36fbf7a29671f6c6d134296b141def7c2"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.113.0/multica-cli-1.113.0-linux-arm64.tar.gz"
      sha256 "6c92626f44923b2ff75363249cbf1e070a828ba8142bb2419f1ac9963327f66a"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
