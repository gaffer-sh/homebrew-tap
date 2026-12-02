class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.11.1/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "67240a1be84035fc556fbf65b1f147e4f7f1f6be895db04aa508b2db23ccd7b4"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.11.1/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "08cd4c5dc7d902257ea28a7b013934593c78191918985aedb8a33d4992baa01c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.11.1/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3df075e2d0b015593b73411f9ca7a77f3dbd5f7c936e06028566a012685b7bc9"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.11.1/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d702e775cf2d3d42491003a25640c2f2033dac96bc0cdbdfe611c31acd0e48c"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
