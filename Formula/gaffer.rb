class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.12/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "12eb7113cb4ab343f825d750c54f8ec493f877b1172c45df7f1d0e82431546e0"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.12/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "ceef706442046647752975afc82426d83ec6002924b5aa99dcd3025e7349f279"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.12/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca303bf1fce95b5ac417aff528ffa373a9d0d837654f8ca07166819ad319d43c"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.12/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62c2fcb285c2d921ce805432a7d0e5964b534126b67f8c3620ccfe669bdfc260"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
