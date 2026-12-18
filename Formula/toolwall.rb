class Toolwall < Formula
  desc "toolwall"
  homepage "https://github.com/YusufDrymz/Information-flow firewall for MCP tool calls"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YusufDrymz/Information-flow firewall for MCP tool calls/releases/download/v0.5.1/toolwall_0.5.1_darwin_arm64.tar.gz"
      sha256 "bd394de934e9df8143aa6daf8cc1bd9638db06ededc3875088d64831c0f6811a"
    end
    on_intel do
      url "https://github.com/YusufDrymz/Information-flow firewall for MCP tool calls/releases/download/v0.5.1/toolwall_0.5.1_darwin_amd64.tar.gz"
      sha256 "e9130e9535de020d9a863613f5a8a637beff72985ae4171efe4b2dbccb720154"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YusufDrymz/Information-flow firewall for MCP tool calls/releases/download/v0.5.1/toolwall_0.5.1_linux_arm64.tar.gz"
      sha256 "8fcb6e4db2c0a466a7e56177adbdc6a190ef7788c1ac7ba8d1617805bb82dd5c"
    end
    on_intel do
      url "https://github.com/YusufDrymz/Information-flow firewall for MCP tool calls/releases/download/v0.5.1/toolwall_0.5.1_linux_amd64.tar.gz"
      sha256 "76198b37c32d030dfc61446dafa90aabfbdb24864d91721d0d0f1ea896f04245"
    end
  end

  def install
    bin.install "Information-flow firewall for MCP tool calls"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/Information-flow firewall for MCP tool calls --version")
  end
end
