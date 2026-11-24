class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.3/repowire_0.21.3_darwin_arm64.tar.gz"
      sha256 "e8b533e826655155e7d1f3633bdab10c684d32dd231f9716d45cc4971e21401e"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.3/repowire_0.21.3_darwin_amd64.tar.gz"
      sha256 "3ca947c37db6b0d59b595b1bf5d10376942031ba03278dfacdf142626d68d378"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.3/repowire_0.21.3_linux_arm64.tar.gz"
      sha256 "046f556b1b0bc5d280027b0974a007190fc1bdd432f6a14976ea05470cd24a5e"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.3/repowire_0.21.3_linux_amd64.tar.gz"
      sha256 "0863f148cac7fd5ffbedf7ca00f25891ea6a2db3d6de24c9dc4272e45f49b8be"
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
