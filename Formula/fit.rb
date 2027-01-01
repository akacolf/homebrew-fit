class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.18.2/fit-v0.18.2-aarch64-apple-darwin.tar.gz"
      sha256 "2dfff6e6ad6c2f8b703a1666f88030fa91afccf2127b6d0cee7d431a981fefaa"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.18.2/fit-v0.18.2-x86_64-apple-darwin.tar.gz"
      sha256 "50ea07c2ab20be7c9c61301866bf80e15ea5bf0895b95ddd42d48a83b823e085"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.18.2/fit-v0.18.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "acd5a3524e9b8e7b8b649d3227a1d1470a2f3b25ffaaf4e32ac52faaa8e5b005"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.18.2/fit-v0.18.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "79b6321efbb2adf912bc5e091ec927d42375430f03d98c55651930204d8ddcc7"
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
