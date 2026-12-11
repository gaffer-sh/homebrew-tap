class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.3/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "e46ee362620265981e84d25f227d1f8c7d56237f99e6097f117bf53d81115571"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.3/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "7496a90698e39d91884dfd75dd15fe88a29ba2e4e04a45a43625f8ca57b4f5b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.3/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a8daf68f82b8c984acd474dcbb199acdd52808d9cd98b3ece83c0cc1878cf49"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.3/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43f130bfed836ce0e3d953ea92cc23a86c53c9711593f3fdc61fa12dc0239ff5"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
