class Rexmux < Formula
  desc "Agent-to-agent mail for coding agents running in Rex"
  homepage "https://github.com/prassanna-ravishankar/rexmux"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/rexmux/releases/download/v0.1.0/rexmux_0.1.0_darwin_arm64.tar.gz"
      sha256 "2c86234f7985be9d454d1dc2e157e8c069567c58bb58570b7724652496e7697b"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/rexmux/releases/download/v0.1.0/rexmux_0.1.0_darwin_amd64.tar.gz"
      sha256 "7066f7bb370701f91cb5dfd15f3c3bfa502ea7fc81867fec9fd330877f71b342"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/rexmux/releases/download/v0.1.0/rexmux_0.1.0_linux_arm64.tar.gz"
      sha256 "410b5bfc267829b187f505b26a692af21bf709b1add8365eb4a085b6e1860bc7"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/rexmux/releases/download/v0.1.0/rexmux_0.1.0_linux_amd64.tar.gz"
      sha256 "270aa20743f021bb0f0d6fbdf4e0017ba3d9b713ce3373d1d88c44dcfe5c241d"
    end
  end

  def install
    bin.install "rexmux"
  end

  def caveats
    <<~EOS
      Wire rexmux into Claude Code and Codex with:
        rexmux setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexmux version")
  end
end
