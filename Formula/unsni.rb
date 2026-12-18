class Unsni < Formula
  desc "unsni"
  homepage "https://github.com/YusufDrymz/DPI bypass proxy and WARP tunnel"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YusufDrymz/DPI bypass proxy and WARP tunnel/releases/download/v0.6.1/unsni_0.6.1_mac_apple_silicon.tar.gz"
      sha256 "e0409f7aa370bdeb3da3bf597532fbcc18dcd1e1be334f0830c03e707ab5312e"
    end
    on_intel do
      url "https://github.com/YusufDrymz/DPI bypass proxy and WARP tunnel/releases/download/v0.6.1/unsni_0.6.1_mac_intel.tar.gz"
      sha256 "c17da13520b5bf5cc0618e9cb390bbff53fc8da0f6ad1dd9f10a1f17a87b36e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YusufDrymz/DPI bypass proxy and WARP tunnel/releases/download/v0.6.1/unsni_0.6.1_linux_arm64.tar.gz"
      sha256 "49e06b8639703436981c21cc8379f466bd0c78ba7d95ac7e9132c0ea1c0e332d"
    end
    on_intel do
      url "https://github.com/YusufDrymz/DPI bypass proxy and WARP tunnel/releases/download/v0.6.1/unsni_0.6.1_linux_amd64.tar.gz"
      sha256 "0582bc88c68e38d22f5e4bfeaed371a9eaa490628b4379998ceee16e2bd6f211"
    end
  end

  def install
    bin.install "DPI bypass proxy and WARP tunnel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/DPI bypass proxy and WARP tunnel --version")
  end
end
