class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.11/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "1b0cb6357b3c142b0582b00c21a3811dd31552cae81beea1bfa919154fc6ca59"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.11/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "0259013be3b1484f278cdf45796430c8a89679a3d703f94c36151ee0625bf5e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.11/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62085c8b7da6d333cbe72c34b4902b5afc45f2ee94c2fe7554d4a363489de6bd"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.11/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36aa1a94d974796dae87a15a803ea8652489b51a4363a9e199c3c1f36d5f4887"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
