class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.0/repowire_0.23.0_darwin_arm64.tar.gz"
      sha256 "ac3ed11cd23492f6bdc6a9526ed02f649330fdbd321baa81d315bcdf57ecb5bb"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.0/repowire_0.23.0_darwin_amd64.tar.gz"
      sha256 "75d0f9b99dd62912135a67e699662babd6fbecc717586dc1f052bde31d13d317"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.0/repowire_0.23.0_linux_arm64.tar.gz"
      sha256 "6ef57f013ef24c2e7bdbea65a875aa64a63cb7a6b810bcd2597c069d7ad254bb"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.0/repowire_0.23.0_linux_amd64.tar.gz"
      sha256 "94bdda099ac8809bc5937ee5ca8aeceed503cf5b68182e0f0570a8bc392c6e39"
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
