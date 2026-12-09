class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.0/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "85d98fed58cc57d99c053b499f0e25ce2f8a6395a7ece5e4c1d6e24eebd2fc02"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.0/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "b5b8767249a65860dbb4e50596dc9057e0bbd451ca4f6e7a3db27401421b476d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.0/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a455e1460d53da131d434958e5f15d3edacbf775afc4885585c3244a526472f4"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.0/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6a727791c0a166a977cfb837fb9dd0e74bd3ef1f4cfa4b51844ecb3052fe48d"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
