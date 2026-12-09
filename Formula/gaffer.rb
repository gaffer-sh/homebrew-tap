class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.12.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.4/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "9028b264537bba9cd32794cd82af07c1419250097e871bf8ce1cec6da4f4fdd1"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.4/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "fa4845ebc784f08588e396587cf90450ea7565d3a1a78975cf489b2f1f201612"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.4/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b99c037e7e820219d669a15e0e1f391163f7e63d57668e289d8bc45d4a3ba58"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.4/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c188ba3865322463a3da0167395eb7941ce05bd3de7d645024638826756e1560"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
