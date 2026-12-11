class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.4/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "d270817e97f1bae8137d75315072d79076a0acbb51b621537d98330b764e8882"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.4/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "a8a2e508b9c5ce3e19ced63e79765929e266bca9c6a038afa9ae78467a3cd562"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.4/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b55073860d2e165b7417ea0eda3a37854ccc75a2eaf5ae02e6f3d422ce5ad0b"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.4/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f34c07aa0c3f7e6c2bc7c96781f2a08e4a19cf3df182dba6765c216fe0649a8"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
