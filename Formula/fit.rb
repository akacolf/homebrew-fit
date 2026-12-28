class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.14.0/fit-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "3c9c3393c8195b578173ca03f744448b7a87180f70f42603aa4a3112ac841f7f"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.14.0/fit-v0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "88a630dbf1cdd92d20498d857fb3c3dabcad673121549ab6fb1a9a9ca835876c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.14.0/fit-v0.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a59e7aeb19628abd6b47e5873ff9976bb7be2faf122c12c1763679841a411e48"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.14.0/fit-v0.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "781127a9cffa746d310086bfc413aa35107137d04c512165eabca97361d38067"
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
