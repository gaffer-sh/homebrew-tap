class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.8/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "d4e8aea87b6f418af635d3963d34eb5138d7529011f59eb0e09598fc886d0974"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.8/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "0b720dabdcf605cbb99848062d4746781700e3b00379a83bd3b0fb168dad540b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.8/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e63ac9eda75b6811a2ae9f2fbea872f7287672767e16eb2df0d2c15627b453d1"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.8/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e21f614c474b4e1592a8dc7db26d522f950547e850de3cab498a50971119f0ea"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
