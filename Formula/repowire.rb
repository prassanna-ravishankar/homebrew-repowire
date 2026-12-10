class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.9/repowire_0.23.9_darwin_arm64.tar.gz"
      sha256 "3f6d861dc81cf66261cc9ed2f102dc308ce426527ce8c7118fcae22c4ff53189"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.9/repowire_0.23.9_darwin_amd64.tar.gz"
      sha256 "262daeff1a927749733b5b3f98a7348ba5e68875318476ca44df2888afe63207"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.9/repowire_0.23.9_linux_arm64.tar.gz"
      sha256 "78a74018c655cc45b6d9922f80420198a46f4a43c1a9e88287e0faf4ab31ca23"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.9/repowire_0.23.9_linux_amd64.tar.gz"
      sha256 "8508769b7c05973b3511a77ff94f219263a4a68a1d58ca6c4b66a65cfcc55555"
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
