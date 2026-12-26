class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.16.0/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "7059674ee9a64a1d55b09372f9425441c04616456e6fa7858ddc305c980f1b41"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.16.0/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "f0c1bcbb120a8a3e1e7da11984f50afef6009eec2759d94a26b7db6d5bb12a67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.16.0/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c32838095fb6c162fb869f6c727a18e14be3e6b17b73ed9fe620a4ea3fd71a35"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.16.0/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4db05632f0e3c375f53b12e5542dcefe1e90a5dd7bf67f0d7175e7d9a1d1efc8"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
