class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.18.1/fit-v0.18.1-aarch64-apple-darwin.tar.gz"
      sha256 "b520eed5d203824d62adb575f5e34d50dd4007d5f8a70cb61de046c2e13d728f"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.18.1/fit-v0.18.1-x86_64-apple-darwin.tar.gz"
      sha256 "1a52104c1519db69617be28a63705e4505767bb131b2ba3556d4fd3dc6f3cdde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.18.1/fit-v0.18.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0492b2e7b9499f9342dd624bd3e62d9e662501823eecf3b906227bf82858968c"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.18.1/fit-v0.18.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25032675bf1a6b373d6966be683d8ee7e62516355f783e464dfcfe285167d52d"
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
