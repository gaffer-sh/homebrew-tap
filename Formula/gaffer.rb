class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.1/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "11c9e64e719cb571c51c57dd2fde1b34ffaf8ff9013ed2e2dadd86e3395f09da"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.1/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "4ea31ca9c135025c5ef40b81087da874a51ec28b9491de24760e10b6500dc01c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.1/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04723bb58846c3395bc18542d775135f1fdecb7506c742282bf77ce71dabe2d8"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.1/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9358304481044f5332f76fa5f3dea36d951fc550f9a7c322dda2a60d788dec1f"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
