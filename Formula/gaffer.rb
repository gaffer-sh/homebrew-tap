class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.9/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "9247ffceacf1b3a1cfcaa7b5998c7315eda00c231255b113f9d9fee70dd5ee00"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.9/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "d7af6618838b5505fddd3a9aa8e3aaa4023e28446e07517f25c458caaced997a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.9/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "77fe85f878fc28757afa6e1e904bf37b37714571b148de24ab6a6661c701ca28"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.9/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6689f64138719f0ebeea481a3c78d363633d55a79dd77d5a1aa06533459be675"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
