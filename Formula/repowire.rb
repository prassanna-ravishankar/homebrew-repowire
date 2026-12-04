class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.2/repowire_0.22.2_darwin_arm64.tar.gz"
      sha256 "a430c61806c8e5feaadaccd9520c2b39b726ab69a2e4c4f9c68d5769b01a4cb7"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.2/repowire_0.22.2_darwin_amd64.tar.gz"
      sha256 "a9c0d8a625fc80b8e5ca95ce6fab2165951dc1a0cbf98dbfda5700893569890f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.2/repowire_0.22.2_linux_arm64.tar.gz"
      sha256 "1a18524d27e1138be033a7f33d46129697da2e60eb7e97b5f4c4792a00614c8b"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.2/repowire_0.22.2_linux_amd64.tar.gz"
      sha256 "7320f90aa5c746b0a2a8c7db6b2c5c137985f4694ab52b8158ad40b621db4cf1"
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
