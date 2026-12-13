class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.7/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "8e631eaffe3eb15c4a76732fd624f4e468abe9a0b8d0d27e9c56b823c9ce0cd5"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.7/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "ca46838af6479a288859a7bbdcef1fdc9530b7b3c471d7d3b97611f4cc04d98b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.7/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "658d0da92547148d9603c877eabd19b5996cf0a934e7f83ccc5851d415c2af6f"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.7/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb217a4a73e749364ab444ea902c4e4041ec1d53f0541b35d2a7acf72a4d1240"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
