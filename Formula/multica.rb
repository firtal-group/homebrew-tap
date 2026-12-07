class Multica < Formula
  desc "Multica CLI — local agent runtime with interactive terminal (Firtal build)"
  homepage "https://github.com/firtal-group/firtal-cerebro"
  version "1.119.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.119.0/multica-cli-1.119.0-darwin-arm64.tar.gz"
      sha256 "b1c20b93fb33042b7d375d64425381f885fa28720378c665dcca90948785fb48"
    end
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.119.0/multica-cli-1.119.0-darwin-amd64.tar.gz"
      sha256 "d9ce2f2f65313008ffb40034f2418f36d7c16404955dc26476a84eab80193868"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.119.0/multica-cli-1.119.0-linux-amd64.tar.gz"
      sha256 "45d9d321740a77978ed3649348759134bf3ccd0439b0cdfb6b7ac4a75538a15d"
    end
    on_arm do
      url "https://github.com/firtal-group/homebrew-tap/releases/download/v1.119.0/multica-cli-1.119.0-linux-arm64.tar.gz"
      sha256 "fe6ec25abfc42349305770ba6ccd2a8245f3acc4a473d990d0442d920f3c4da0"
    end
  end

  def install
    bin.install "multica"
  end

  test do
    system "#{bin}/multica", "version"
  end
end
