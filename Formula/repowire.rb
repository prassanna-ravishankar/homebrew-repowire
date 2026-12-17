class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.2/repowire_0.24.2_darwin_arm64.tar.gz"
      sha256 "301f654cb1a3bc790314608c752f14836d08cc0fc249648019634f763c6e3ba8"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.2/repowire_0.24.2_darwin_amd64.tar.gz"
      sha256 "f644787809154d00b2055bf690ce6b53417704a8a60577f0518ab3bf86549b67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.2/repowire_0.24.2_linux_arm64.tar.gz"
      sha256 "caa089ec36b4ea23f138653958b36907dff2681112315dfc8e743ef5f812e88b"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.2/repowire_0.24.2_linux_amd64.tar.gz"
      sha256 "e9da2e9f2b2fff7b314600a02290f0ec3881df4dd883a932d97a09e6b828ff2b"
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
