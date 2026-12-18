class Vibetop < Formula
  desc "htop for your AI coding agents"
  homepage "https://github.com/YusufDrymz/vibetop"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YusufDrymz/vibetop/releases/download/v0.1.1/vibetop_0.1.1_darwin_arm64.tar.gz"
      sha256 "223e523a5a73d5541e86635ee364263b0632f05d0977eb2ae42baebec98fbda0"
    end
    on_intel do
      url "https://github.com/YusufDrymz/vibetop/releases/download/v0.1.1/vibetop_0.1.1_darwin_amd64.tar.gz"
      sha256 "af86afc805796fbf29db7b5e86f2818798915cadd482843ac1a6b7995aab79a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YusufDrymz/vibetop/releases/download/v0.1.1/vibetop_0.1.1_linux_arm64.tar.gz"
      sha256 "97d4161df5c35f66b383c87cd1ff9d7626ead74b20461054b3cc0bb855c607e0"
    end
    on_intel do
      url "https://github.com/YusufDrymz/vibetop/releases/download/v0.1.1/vibetop_0.1.1_linux_amd64.tar.gz"
      sha256 "a8f1ebdb65b2943f57cc8f371d42fe0c10b0ab50f31b53ade43274f16d92ccdf"
    end
  end

  def install
    bin.install "vibetop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vibetop --version")
  end
end
