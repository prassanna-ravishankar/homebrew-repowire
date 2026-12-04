class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.3/repowire_0.22.3_darwin_arm64.tar.gz"
      sha256 "e94cf07fadbb46c86d4495508600f94316d82bc43cc4c26e6bb06a34272b9746"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.3/repowire_0.22.3_darwin_amd64.tar.gz"
      sha256 "b4ddbcd17af130aad996db472fb68df3dc58370e1c60ccf50c3c46270da7496f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.3/repowire_0.22.3_linux_arm64.tar.gz"
      sha256 "56f32502f290c7ecdb06064ba96c797dc7b6c839de7a126c4dfddb96fb3a91c4"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.22.3/repowire_0.22.3_linux_amd64.tar.gz"
      sha256 "b6d0678b1fd26250e4c56c9d71851b3997ed64c33e1a081b6da7f01ef055c32f"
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
