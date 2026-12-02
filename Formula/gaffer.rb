class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.0/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "38e104db22ae3c011ab873605a0f0213ebabb35bfaf8df3412346ef19a901cbc"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.0/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "3e755fb8961722123860f58ab5f11a824943957c8278837bb857fc5669bef46c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.0/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "baee816fba284d3a7608064b2d15809af8ad775b615448a9d7bf1a19b22c0f4e"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.12.0/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d57b3da4651b4c9640427f2859d6b13e6afed9f25c59e968e4121c649dd54d2"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
