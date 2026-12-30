class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.17.5/fit-v0.17.5-aarch64-apple-darwin.tar.gz"
      sha256 "5d0d762abb3bee719226c97280e55eff1982ea114970d741b306d5290da85a47"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.17.5/fit-v0.17.5-x86_64-apple-darwin.tar.gz"
      sha256 "bcdc1129df84376e2714b9b1cb1c198465d4eecc7e79d25a91405e5b0275af75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.17.5/fit-v0.17.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9adc54d5efb036c07666c73254bff07420292af92bed0a30af880b639a2422b1"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.17.5/fit-v0.17.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a32a878ed995a5fbfa2e8b6c808298d1aa6223d0c89954e92226bb82409b107b"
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
