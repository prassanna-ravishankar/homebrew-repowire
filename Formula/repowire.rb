class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.5/repowire_0.23.5_darwin_arm64.tar.gz"
      sha256 "dd8ee5995f5e7d65eebae0442dee20f5b5f20d20dfe30777d674033d4fccc605"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.5/repowire_0.23.5_darwin_amd64.tar.gz"
      sha256 "fbba62799d56fc7203778e4d5165a557c0f99c3a5d9ed811dcd8e8097dc8b492"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.5/repowire_0.23.5_linux_arm64.tar.gz"
      sha256 "e50b5583a29f7f157b045dad6751c5575d649708a47a40a2317a952843cae730"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.5/repowire_0.23.5_linux_amd64.tar.gz"
      sha256 "46e100e4a322216475b088a63935814d9d2d79c59eb69532169c290786f0381d"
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
