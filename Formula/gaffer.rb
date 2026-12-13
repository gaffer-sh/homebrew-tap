class Gaffer < Formula
  desc "Test analytics and intelligence for your CI pipeline"
  homepage "https://gaffer.sh"
  version "0.13.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.6/gaffer-aarch64-apple-darwin.tar.gz"
      sha256 "229e4c7b9ee39b973d5fec1c9ec0979a43b97429329cf18b310fed69f8bace15"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.6/gaffer-x86_64-apple-darwin.tar.gz"
      sha256 "c56f4b130f2be868fdd7ebfcf5390ecdf1af2bfb90720fd64ec96c7de0ab53a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.6/gaffer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f22718ccbd8deedc4645c22d02212d266f5157241b6b38c3713bda385c2fcdb8"
    end
    on_intel do
      url "https://github.com/gaffer-sh/gaffer/releases/download/cli-v0.13.6/gaffer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c235202b9e34b4aeb592b0bcbab84ea536c301c49cf555a6e6cab9a3a80d18e"
    end
  end

  def install
    bin.install "gaffer"
  end

  test do
    assert_match "gaffer", shell_output("#{bin}/gaffer --version")
  end
end
