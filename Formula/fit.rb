class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.16.1/fit-v0.16.1-aarch64-apple-darwin.tar.gz"
      sha256 "e19b650de21eed2514d0e0032645744001f365ca13ed94067080e61aee8efe8c"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.16.1/fit-v0.16.1-x86_64-apple-darwin.tar.gz"
      sha256 "2c0eab811d68b65a3cb9d596bb19a5a10e9d9ea87ff24faeb488c6cf94e9cccf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.16.1/fit-v0.16.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6577a178c23b99c8a27032d63692eafa0b1ecc638d6d1c881eee02853ecdc465"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.16.1/fit-v0.16.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4875e8094e7ac3812391a20e557f1c25e0719a9ca08b02af160d16e4efba3d4a"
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
