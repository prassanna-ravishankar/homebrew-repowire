class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.11/repowire_0.23.11_darwin_arm64.tar.gz"
      sha256 "77eca884605fac91d9ac2e44fed7f6b0f98de43c6392c0c860437c6cd927b576"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.11/repowire_0.23.11_darwin_amd64.tar.gz"
      sha256 "21f9287bc256cea3ddbca0c221cc1dbe2f49b4cf476d89bd010dfbd1b7b0e1f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.11/repowire_0.23.11_linux_arm64.tar.gz"
      sha256 "d3481d700bc6afa65bc674cb1ef4ea1bfaa542c2b042c0365da9ba72b584fcc6"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.11/repowire_0.23.11_linux_amd64.tar.gz"
      sha256 "c52141d04688ffe389b11c0a4f499d7420d5a28e2f1bafb6c0107041b32d5142"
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
