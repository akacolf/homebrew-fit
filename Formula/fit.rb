class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.17.0/fit-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "1662d490bdadc460f99e6b713a2c2d1e5d052a9cabab0230710e7bce48c39de4"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.17.0/fit-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "8469990d02a7b860258f33db950b70ae1d5b05cc9bcf3a4424eca50019056be2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.17.0/fit-v0.17.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b8a88cba8decc27e1a674f6802d4e90db6859d830e2f5c7240cef88478e2ef9a"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.17.0/fit-v0.17.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c477260baf5feb193a16158bf337bae1c02171b7da9ed27af2bdbaed5c846321"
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
