class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.4/repowire_0.23.4_darwin_arm64.tar.gz"
      sha256 "c09ffda21c605f5493942a87a5bb0e8e7a0204d134c7f559b7c32d0b6e386f60"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.4/repowire_0.23.4_darwin_amd64.tar.gz"
      sha256 "9bc350863697fa0604af0749dbc9f6c24bf1c1454e2d85152cdf444feb1b690b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.4/repowire_0.23.4_linux_arm64.tar.gz"
      sha256 "fe67e98760b8c0040fe72aa160aa395ed09ccf5c39813d184ba847ef7c9c13aa"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.4/repowire_0.23.4_linux_amd64.tar.gz"
      sha256 "be7428411282040bdb2040733a6c66a50d8ada7fd1282199cd5896052b0d7a12"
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
