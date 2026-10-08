class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.0/repowire_0.21.0_darwin_arm64.tar.gz"
      sha256 "2699ba1a09e97e265e1e586abbf163b6a6b941e16bc4edb4772adb7a6b35bfd1"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.0/repowire_0.21.0_darwin_amd64.tar.gz"
      sha256 "25a12e2ba33a33c18bc56ea65e872246d0dc6e513f0996a8403b6f4ea0ae3e15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.0/repowire_0.21.0_linux_arm64.tar.gz"
      sha256 "f281e64b8f9e9977934424c2b14cae7493697a5febbab4e53a28813dad0ae155"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.0/repowire_0.21.0_linux_amd64.tar.gz"
      sha256 "6d01c4201cef2569bea106b1800d16be5ec2a9b57a1097d2b41a2e33d4fc7f51"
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
