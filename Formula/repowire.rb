class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.2/repowire_0.23.2_darwin_arm64.tar.gz"
      sha256 "b1307b39bb0f8b8cbc689c59695c78b38609a6cfc71766667b0665b24d06c7ef"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.2/repowire_0.23.2_darwin_amd64.tar.gz"
      sha256 "4c42455b4e821a9ce2eddda95344cb9cafe6cef1d76ee68db5b53c2302effca6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.2/repowire_0.23.2_linux_arm64.tar.gz"
      sha256 "98eb65e85c29416e5110f8b0508b39bd368fcdc663b656f9937f886c2f22c0b0"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.2/repowire_0.23.2_linux_amd64.tar.gz"
      sha256 "c9c98ee18a6c0c139c592a51ced796cbf89f670eec64f3dddb7623db12714b39"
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
