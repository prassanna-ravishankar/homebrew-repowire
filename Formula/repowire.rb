class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.0/repowire_0.24.0_darwin_arm64.tar.gz"
      sha256 "11233e92c65572acd5c0bb69f15482ee369e624d33aad8c65a1d209b9f6e6be7"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.0/repowire_0.24.0_darwin_amd64.tar.gz"
      sha256 "461866658b2adb8d75a009db1d1b391db92c206ebc5d22fe1e5e60574378e7bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.0/repowire_0.24.0_linux_arm64.tar.gz"
      sha256 "3e0aa2a7ab8c23ce403c80ec34826651cdbf741dfc0803559489ab85142f6384"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.0/repowire_0.24.0_linux_amd64.tar.gz"
      sha256 "8408a526774f68593418c17db33f78fe4507802db7545c442e70d4aa4f75c96f"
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
