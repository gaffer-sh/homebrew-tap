class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.1/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "d099cc1db31f264a08271339bb9b3b0835c2dd32624d79bcad338886bb779996"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.1/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "05eb52b17bdb9c123f89892413ecc3841222226b3e2dee114af320f42a871e5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.1/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c73ff0e4b1546e9125de060867127f0e209a3c7de9d0a6e411d522d2f853e9e"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.1/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9dfdfa468d7fb1fae0ab7b6d3aa2cf8d75bc89cb9469731fbe665e499a8eb711"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
