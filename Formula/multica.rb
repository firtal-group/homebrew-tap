class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.122.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.122.0/multica-cli-1.122.0-darwin-arm64.tar.gz"
      sha256 "70b16c1a2f45897ae90ecf224ee642ce740401e664c11e7c53b473ecfcb8b95f"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.122.0/multica-cli-1.122.0-darwin-amd64.tar.gz"
      sha256 "3aa2a9894baf63b8f3bb37cb7f71a5d16d806405c42006b8b365f27af2c9c3c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.122.0/multica-cli-1.122.0-linux-amd64.tar.gz"
      sha256 "75a8bdcbdeafccaed3f50335c9fd4cc82b7538ed26ffd356ca69cb3877d1a346"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.122.0/multica-cli-1.122.0-linux-arm64.tar.gz"
      sha256 "f1d15f6a9e4b6ac51b2f9dae86e636defe251e647ae6890958fdf5ef2cda4791"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
