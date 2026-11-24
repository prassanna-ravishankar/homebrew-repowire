class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.2/repowire_0.21.2_darwin_arm64.tar.gz"
      sha256 "1a1d404a4e2caf33b794e7910deac7d94ef6cf412a7c4c1287ac71d4296eff77"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.2/repowire_0.21.2_darwin_amd64.tar.gz"
      sha256 "44c5d9fd3fc3d18ee37dc4a3ba96db654fa87b5812412e407492111857872db1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.2/repowire_0.21.2_linux_arm64.tar.gz"
      sha256 "a03708890b68bd88b3e5906bff06909bc03e4309b4ca40f35b89a0866f7a5ed2"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.2/repowire_0.21.2_linux_amd64.tar.gz"
      sha256 "8967154af501b29fc4540c787498c5d25182107eb0502de0f0608beb9801cfbe"
    end
  end

  def install
    bin.install "repowire"
    prefix.install "web"
  end

  def caveats
    <<~EOS
      Finish setup with:
        repowire setup
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/repowire version").strip
  end
end
