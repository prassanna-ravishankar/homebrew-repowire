class Repowire < Formula
  desc "Mesh network for AI coding agents"
  homepage "https://repowire.io"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.13/repowire_0.23.13_darwin_arm64.tar.gz"
      sha256 "861506a6095623d7eb91bcd5f0d0453d96f9c70f2caf10169835e037902992a4"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.13/repowire_0.23.13_darwin_amd64.tar.gz"
      sha256 "047338bb5a821258f9de31e73d87963f329f7dbcbd48b54cb7fa341c3c5f639b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.13/repowire_0.23.13_linux_arm64.tar.gz"
      sha256 "e7bd98f4ebaa8c51ee4db9874b5aec49d9e5a414954ad5e9fc4c0ee7115672d3"
    end
    on_intel do
      url "https://github.com/prassanna-ravishankar/repowire/releases/download/v0.23.13/repowire_0.23.13_linux_amd64.tar.gz"
      sha256 "8cad87f2c1ccd9040b3a512b6a4dd77d760cc95b43c7f3747339cdc6982a66d0"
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
