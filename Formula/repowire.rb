class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.1/repowire_0.24.1_darwin_arm64.tar.gz"
      sha256 "687aea97d697b0b793679b176a6412a4d8e50307ece5d554443b380cb83444b1"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.1/repowire_0.24.1_darwin_amd64.tar.gz"
      sha256 "1eaab798eb4d09841e39733720135b45f5043716e3cc634e6deb1bcd9109adba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.1/repowire_0.24.1_linux_arm64.tar.gz"
      sha256 "3f735c951f37822b8b43362ea06f6a4a63a9b3bf6d90391b7a948d325a19506d"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.1/repowire_0.24.1_linux_amd64.tar.gz"
      sha256 "0bf30017a05cdbb1819e91171d817cb845af547bb55bb14e342f2fb5e11b6bc6"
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
