class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.17.1/fit-v0.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "60498119a33afaf47fcee6106e0e1fc9066579862c1bfe5d8ca4929697e62bc1"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.17.1/fit-v0.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "0e610b03040e6bbac7fb876c6cb4e1aa7a11db352e78a9e0f61d56053e7ce310"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.17.1/fit-v0.17.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4506709bef6a5522a439e3ddbfef42a0a902b12e955be1c0b23bf5fe26753f9e"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.17.1/fit-v0.17.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0979f0b7dfdeb9b3482c31d0c3062af79593a104ec01ba0d0800480ec38484a5"
    end
  end

  def install
    bin.install "fit"
  end

  def caveats
    <<~EOS
      To teach the coding agents on this computer to use fit:
        fit agents add
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fit --version")
    system bin/"fit", "guide"
  end
end
