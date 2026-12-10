class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.10/repowire_0.23.10_darwin_arm64.tar.gz"
      sha256 "41be2c9fb361296aaca49ed0dc40b9f2dbfe5c9ecc909ea18772eca053a0f461"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.10/repowire_0.23.10_darwin_amd64.tar.gz"
      sha256 "1dc156dd9e3fe8836357865c6bdc5a4702c55b54980b277c693b3979d4595764"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.10/repowire_0.23.10_linux_arm64.tar.gz"
      sha256 "7e0cb418977b3d08abbf473aba07306ed1d8b7d47c7685e5c12a35603bff7f11"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.10/repowire_0.23.10_linux_amd64.tar.gz"
      sha256 "8421a01b3482dccc303dbedbac38a5cde643e26705329ebd105eb94cf188a589"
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
