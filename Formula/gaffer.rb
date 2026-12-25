class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.15.0/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "7dede4d64048cd8ac3c5dfe5e76dfaf1580783bc3a032816ada71ea88961f097"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.15.0/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "7fd58649d460cfe5cb6e6501c7cd083d1410ba7e4e25d396ee8ef3cde4eb6b9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.15.0/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d1a887ff80d707cf34510da112a3df5a7a85a96007ca5aa7b78e0460c91dac3d"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.15.0/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "21ef71562cebf6250f1e76a60540544be5ab588d25413b990f96b45bad757fc3"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
