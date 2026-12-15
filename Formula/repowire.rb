class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.14/repowire_0.23.14_darwin_arm64.tar.gz"
      sha256 "972c96ae8c9bd6bb28271c8c6408b1b7d3030dfae97c38328f16a966c78b7ff6"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.14/repowire_0.23.14_darwin_amd64.tar.gz"
      sha256 "b4d55c0197afae86a2ca7bad3de916235e2902bcec2dfaa049128b9b815365f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.14/repowire_0.23.14_linux_arm64.tar.gz"
      sha256 "8980db149af32e8d4b38e04537350eef9689c05af343d1bae7eb26cd3862a3f5"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.14/repowire_0.23.14_linux_amd64.tar.gz"
      sha256 "42653a81ce736800b52f55cf20cb0b3be83ca303499826d0d47599677588bdf4"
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
