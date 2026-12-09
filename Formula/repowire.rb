class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.7/repowire_0.23.7_darwin_arm64.tar.gz"
      sha256 "39eab2c8e41830ee41b385d9f158bccc52c5da274b2e07383fb6d26df189f816"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.7/repowire_0.23.7_darwin_amd64.tar.gz"
      sha256 "79b3b943a21f74722921df729bfae3ceb1517e41f8a7fa9903fe2461548f8f17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.7/repowire_0.23.7_linux_arm64.tar.gz"
      sha256 "916b5bd6739f77622d33c54ee88129d461a3aa56f86ddc407e5598888b8a2630"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.7/repowire_0.23.7_linux_amd64.tar.gz"
      sha256 "6d7ff8123bb4082c96348c55b2c8ef73422599f18a86aa131c7288b8d95e10c2"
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
