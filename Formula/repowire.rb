class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.1/repowire_0.21.1_darwin_arm64.tar.gz"
      sha256 "38f9d91d32369e8dfdded554bc7d6e6baec3fb3ae900f9967a642924883218e7"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.1/repowire_0.21.1_darwin_amd64.tar.gz"
      sha256 "425730c11f27620fbffda30db19e9751a5e811197665f3c58be6ad993b3b4d7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.1/repowire_0.21.1_linux_arm64.tar.gz"
      sha256 "38d345102c925ce2e9931da5311530e15a3f5aaa5b73f0b2dbc3015b0bd53661"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.21.1/repowire_0.21.1_linux_amd64.tar.gz"
      sha256 "a476e880f630ab653ad6e6f9e9b47397216d9bb22611efb369682437f2a5e055"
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
