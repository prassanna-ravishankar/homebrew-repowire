class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.6/repowire_0.23.6_darwin_arm64.tar.gz"
      sha256 "3289908d5203ccd984928adf46e890632a922c08ab8a239d4d6e3c149e0dab4b"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.6/repowire_0.23.6_darwin_amd64.tar.gz"
      sha256 "812e3d117a3574b6b96d53664f81c214e14082afb80442bc2f218093b91dbf08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.6/repowire_0.23.6_linux_arm64.tar.gz"
      sha256 "648d1f2fa21b61532b0cdb579895531b51c4e5db821b3bac081fec7107f44f3c"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.6/repowire_0.23.6_linux_amd64.tar.gz"
      sha256 "56538e6b3945bd1d0498cff627e2a7dec2029d87283ac058d08efd8a11a95cf4"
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
