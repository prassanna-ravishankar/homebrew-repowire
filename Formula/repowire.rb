class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.12/repowire_0.23.12_darwin_arm64.tar.gz"
      sha256 "25aba934b0cf782e99b9acde2d8753e7f7c65fec42f8afeef2f02130bc960e1d"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.12/repowire_0.23.12_darwin_amd64.tar.gz"
      sha256 "348af3177da5998da811fb5e86f07d0b1ef72c49c8ea198f6cd07cd1d1352de3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.12/repowire_0.23.12_linux_arm64.tar.gz"
      sha256 "575e0bc78572d60d2f96ac917fdffae0b0ce7df1161afac91003714aae3cc8e1"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.12/repowire_0.23.12_linux_amd64.tar.gz"
      sha256 "eaa9e8c22599d7c382018b8e39a414fbd42767d8b08f93033c6f9ccf6522c62e"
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
