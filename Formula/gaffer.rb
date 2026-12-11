class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.5/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "729d00bf75131edffd4dd80c078c4219c886ad70fb52fdc0acc1670d3038b64d"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.5/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "509fcf3b56025f81ec3c21f8f810cb318f29a43fdb74a832bb18da4c35c4ccd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.5/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1743104f08bc625e2065115df8ceecdd0d30953e67c1a4e883ac3117a3485e5"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.5/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79110e9f63e4f455608261b56497b5412cd670d16925e556572a6a01b6d5d5ff"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
