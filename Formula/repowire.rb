class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.1/repowire_0.23.1_darwin_arm64.tar.gz"
      sha256 "82571d9132be8590e588e8da0ea908e22554ee57116f0c9d5c40621a8854c6b3"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.1/repowire_0.23.1_darwin_amd64.tar.gz"
      sha256 "49e41bbc7c346cc08a6957f307f1173e5413da019ea49993c12378b88b4ab1ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.1/repowire_0.23.1_linux_arm64.tar.gz"
      sha256 "001d853aca445baf34b09d938ee5adcd2137ae844d980f36da20b84c1d900ee9"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.1/repowire_0.23.1_linux_amd64.tar.gz"
      sha256 "4756501ebdb8b8385eda4076d9bebf3668247de0596085f8a88fa8df9c1baacd"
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
