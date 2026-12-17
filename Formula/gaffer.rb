class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.10/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "1bb6a15422a11cdaf343277bdafdb04fbe7bf7dc68874aa2d82c69c5da8927c3"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.10/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "87f65cdf0734d157312f65b4fd6621ac8802fd62216aabf0a365d6f424f52940"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.10/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c6541a0de4fc6e3e84339ac2a9b18ae7d459327a7fa365f18407039ba0900d3"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.10/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3cb26af261686f2c16296fd74fd29ac7ade70752e76db9d6a4d50b681194dcb"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
