class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.11.0/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "9062a966cf299899f792d67547d23446e05b4c80232dbce47950ab6480d27739"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.11.0/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "fb26d31b007df9f4a8ffab78ae8cc6e4a372c593636f17f462022bd577ed2ea3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.11.0/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf2692447555ea6c54d906098fe024f0de20c376d89961aa60890efcd71e130f"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.11.0/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b3f2a156c20b802957c154a52ecb694f052db796b1e8abb946c17faa0b58d41"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
