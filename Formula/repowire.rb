class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.1/repowire_0.22.1_darwin_arm64.tar.gz"
      sha256 "fa99b87637a4df02b63084298d00f835718fe46a638e20636411527136c4cbdb"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.1/repowire_0.22.1_darwin_amd64.tar.gz"
      sha256 "2089b8f5ffc4377663ba03fabe854c16a93f2ebde4f1b628dbfe8db70861942c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.1/repowire_0.22.1_linux_arm64.tar.gz"
      sha256 "90c6509c6a8718f137a6506dbe5bb733649cab0927e36d0c5076c4160cfd9e0f"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.1/repowire_0.22.1_linux_amd64.tar.gz"
      sha256 "003c880e07fadd163e5ea547b1acc0629b1212445e52b323c3f0ac3e74e790ec"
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
