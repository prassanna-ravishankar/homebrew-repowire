class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.8/repowire_0.23.8_darwin_arm64.tar.gz"
      sha256 "1589f10304e83f3688db9683dd0d164b9dfc3c83248826550586a385308829d2"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.8/repowire_0.23.8_darwin_amd64.tar.gz"
      sha256 "b8482f3c97e7abbe16355c36b3d9e4b5c16a25c4e44dcd5242c2cd0bb6e8b0c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.8/repowire_0.23.8_linux_arm64.tar.gz"
      sha256 "abb35cae7adb016c6a689fe5794427e9459d4cf0a93be509f97a7f8177cf6e94"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.8/repowire_0.23.8_linux_amd64.tar.gz"
      sha256 "233e11fd16325b2f68a2c14cbfa9c43e236af16215702462fe65bbf635beec04"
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
