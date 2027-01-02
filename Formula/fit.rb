class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.18.3/fit-v0.18.3-aarch64-apple-darwin.tar.gz"
      sha256 "d797bc4cc3225ff79adc08cdeb372a48b433cbd632eeb4f4dbe8fd7df7571d1c"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.18.3/fit-v0.18.3-x86_64-apple-darwin.tar.gz"
      sha256 "3cfde337738730bbf07226a32060366c46b8aac6ff717d291193599339860a08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.18.3/fit-v0.18.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6771f4069176f11ed8e945af31e4507ed3458da8916980d6e64c0fafcbec8f3b"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.18.3/fit-v0.18.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "154a796fbeefcaaf572afd58af3e183003fc89e646877096f58e54b25a6b5c56"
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
