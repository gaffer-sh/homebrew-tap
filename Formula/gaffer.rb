class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.14.0/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "dfe4b9db890d82cfa8ee4cc9e54e426bda33543841bcc08a583d489ff3353fb7"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.14.0/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "d593251be62b6f35b12d5db6f437d17464f952045eb9756b68e029aa760aeba4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.14.0/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0700763f1e967fe24ab298c555491f7440286b30f33d676c43264de6555a342"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.14.0/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f6fd1c71565085528ea98cfae1ef74c6c3b61d8f60e37182d951dc57e701781"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
