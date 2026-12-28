class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.16.0/fit-v0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "460d3178cf5c2e3968e996a63fca3f0d896b073f19d9a14f6cca31ad71438257"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.16.0/fit-v0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "f7eb23e7b55adf2ec747a50454e6ace0121011f275a0b1f6ae17846b85469a46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.16.0/fit-v0.16.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ebfbe651a1ed69df7f1f9fa4d062921df39bc6b40add5452ed3689ce9390a3d0"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.16.0/fit-v0.16.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c088c9530e673dab5f0646d4922ac19f01076921957ff979b27c64b1e19a2d89"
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
