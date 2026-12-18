class Egresswall < Formula
  desc "Learn-then-enforce domain egress firewall for Linux servers"
  homepage "https://github.com/YusufDrymz/egresswall"
  version "0.3.0"
  license "MIT"

  on_linux do
    on_arm do
      url "https://github.com/YusufDrymz/egresswall/releases/download/v0.3.0/egresswall_0.3.0_linux_arm64.tar.gz"
      sha256 "be40d4e67f84d3f3d786dcc498c72f1db8c504d68406a0d4dee04a647dc565d0"
    end
    on_intel do
      url "https://github.com/YusufDrymz/egresswall/releases/download/v0.3.0/egresswall_0.3.0_linux_amd64.tar.gz"
      sha256 "1a8c7866c7b54fa99fc92286cdd5b878228f14a47a2b6ec43fb7ed79ebbcd1fe"
    end
  end
  depends_on :linux


  def install
    bin.install "egresswall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/egresswall --version")
  end
end
