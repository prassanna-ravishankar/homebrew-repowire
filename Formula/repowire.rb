class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.3/repowire_0.24.3_darwin_arm64.tar.gz"
      sha256 "1a99387e20c8551b0887e9876c93f832ec2f1a9484c333b86be366d87106e260"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.3/repowire_0.24.3_darwin_amd64.tar.gz"
      sha256 "1a1d14e6f99cba58a03637f3d75e3d545bce522e136f8cb176e2b39e8d539126"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.3/repowire_0.24.3_linux_arm64.tar.gz"
      sha256 "b7ddcc81f2941f431e36d5ed01cb846b1b784c1f4b07b8917d6b7d3327d7b53f"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.24.3/repowire_0.24.3_linux_amd64.tar.gz"
      sha256 "157edaac0ab0d0f053f1a2526a4577aef5186b92808aae27c05bdd3f77e085ab"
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
