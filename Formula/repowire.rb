class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.4/repowire_0.24.4_darwin_arm64.tar.gz"
      sha256 "091cdd97493f5d243e34a7f0bcca490395c08ae94543b518b38b85f4922e900f"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.4/repowire_0.24.4_darwin_amd64.tar.gz"
      sha256 "e6d46c3f7765960de4926a475ee5eb3c0bbdd55e010822280d618092dbdc509f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.4/repowire_0.24.4_linux_arm64.tar.gz"
      sha256 "8ec716f70d9955c88a0665936a457fc2419cd67b1ee45f953595f8e811272d7c"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.4/repowire_0.24.4_linux_amd64.tar.gz"
      sha256 "64f2d0579440fafb12c5a709beb58034c7af7ef47b1d5dc2240a9dfc6c772066"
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
