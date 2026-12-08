class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.12.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.3/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "8065125809469fa66ffc8dee4ab4bf08a408a4370556ee8d8861fdcef10c47a9"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.3/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "ab4a1c3db28fffb9519cad6a8ce6f85b0871f99b4c8662e8ff7ef3af67321360"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.3/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a678be95ad2414fa358c2b07e6f00ab0f91d61f1bb0a6dfeb331d40bf0712547"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.3/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "388ce631db26a27de7560e61d59044ebfaacfe8fa35e0e0f378ee7018e1a917c"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
