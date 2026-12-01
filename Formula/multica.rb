class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.114.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.114.1/multica-cli-1.114.1-darwin-arm64.tar.gz"
      sha256 "185f408290b9679bcaf319ae9dfe2f4e493d104515c765d5dd1c7603b86c26eb"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.114.1/multica-cli-1.114.1-darwin-amd64.tar.gz"
      sha256 "8fa7e59668cb98e555cabf624d4a9c81b25abc0cb9a578c37010c97ca28fb815"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.114.1/multica-cli-1.114.1-linux-amd64.tar.gz"
      sha256 "c0ba11b2c71afb5e83e104e5d4062c98c79a48185601a6ff541534d0748f0ad5"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.114.1/multica-cli-1.114.1-linux-arm64.tar.gz"
      sha256 "151ac0cafeada5d9923ab42fdab334acc51546d3e2fa7051a5e9025ea18a58aa"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
