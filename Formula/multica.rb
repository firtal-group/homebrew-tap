class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.115.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.115.0/multica-cli-1.115.0-darwin-arm64.tar.gz"
      sha256 "25b203c32c2fdf6af8ae9b39189bf62e20032bc0385817e3d1e7bc27accd3a98"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.115.0/multica-cli-1.115.0-darwin-amd64.tar.gz"
      sha256 "5de11fd0ca485f7e50422ba9cf29f3469209a24d9faa374c95889a3d637c6f39"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.115.0/multica-cli-1.115.0-linux-amd64.tar.gz"
      sha256 "6a6cd8a197ccb9b14cc10b7dad799c60d96fddcfe45cac0878abb7b45e830ee9"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.115.0/multica-cli-1.115.0-linux-arm64.tar.gz"
      sha256 "6e39cb5fbedaa5bee5b996a16e443be2745a3d21c61bb7dc5ad3f5556a12c6bc"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
