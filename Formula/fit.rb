class Fit < Formula
  desc "Version control for coding agents, on top of git"
  homepage "https://github.com/akacolf/fit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.17.2/fit-v0.17.2-aarch64-apple-darwin.tar.gz"
      sha256 "5109c3e636ae550d3a8bfccb94fe41064654aba9857214e13de49ef5ada3d2a4"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.17.2/fit-v0.17.2-x86_64-apple-darwin.tar.gz"
      sha256 "bb40f72ca18b3451e042f34de37964d558628c3161e33697b6ddb1ed7a84a356"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akacolf/fit/releases/download/v0.17.2/fit-v0.17.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3b5d1473b6da67a83bbb0312882d8702f9a05911143fbd36186fc7e567d88c4c"
    end
    on_intel do
      url "https://github.com/akacolf/fit/releases/download/v0.17.2/fit-v0.17.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba513a0bf41be98b4c9c4df2f16c7ecfd057e836fe67cd2368860588a3801504"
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
