class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.0/repowire_0.22.0_darwin_arm64.tar.gz"
      sha256 "e7378db6f13e3a7b55bdf6afa532bd3a56e84f8cf00c632f38aff6e0a58f5512"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.0/repowire_0.22.0_darwin_amd64.tar.gz"
      sha256 "997abc2b40246370fd7153194ddd0b2e5c462a90211cfd3689d5e7f05d4a56f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.0/repowire_0.22.0_linux_arm64.tar.gz"
      sha256 "d4d4f4b8699c5949fc6991ea6d06ebcff01c82035a974a4a425c13b725ebb065"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.0/repowire_0.22.0_linux_amd64.tar.gz"
      sha256 "03ddffbaa4662e6ce6aabb65beff855550b2db1f5f1d9b66cc80b3e09ec36723"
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
