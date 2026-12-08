class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.12.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.2/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "73a64a98b3e5698966f114179592f2c4aee88b9f7ec9702849299106d328f45a"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.2/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "62cd60d1cb3f462a4c27ea38b6cce32145ee941266f3c1fc4159356bd8630e24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.2/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6eaa11b68c8032affcc1471ccc19514bc7cda5f5b6de1c474467a42bc729fc6e"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.2/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dc4683b51323488e50688f5650b5f5df8ee7658ec77c21bb41cbae4098e9b28"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
