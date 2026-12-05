class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.3/repowire_0.23.3_darwin_arm64.tar.gz"
      sha256 "105b42929ff4ddd845eb2ee98446d79b3c855a8023505440a034c907765475e1"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.3/repowire_0.23.3_darwin_amd64.tar.gz"
      sha256 "6d57c3658f0bc965f37bf8ba7e40a5b4af4df076a94b97b0be807cf78860450e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.3/repowire_0.23.3_linux_arm64.tar.gz"
      sha256 "4cba847d5d950513c07723177471b46e70dfceeb261f1aeca691fb96d140c260"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.3/repowire_0.23.3_linux_amd64.tar.gz"
      sha256 "025906183f362ee06374596d39f31cf54a203d4cd8af189e5fa869463ec355b7"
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
