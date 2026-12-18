class Vibetop < Formula
  desc "htop for your AI coding agents"
  homepage "https://github.com/YusufDrymz/vibetop"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YusufDrymz/vibetop/releases/download/v0.2.0/vibetop_0.2.0_darwin_arm64.tar.gz"
      sha256 "1c81fc0b9226689bcaaaf614454b6f8a67ed16cbdd63b633d374c61724f51f91"
    end
    on_intel do
      url "https://github.com/YusufDrymz/vibetop/releases/download/v0.2.0/vibetop_0.2.0_darwin_amd64.tar.gz"
      sha256 "03ad66018e33d6e42d13ab38536a4273af96fbdce956cdcad6b2f8dbf50b263d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YusufDrymz/vibetop/releases/download/v0.2.0/vibetop_0.2.0_linux_arm64.tar.gz"
      sha256 "b2f3beca6ce425e1783ddba1deb4de1f9834a5603619188018bae01bc6e84c20"
    end
    on_intel do
      url "https://github.com/YusufDrymz/vibetop/releases/download/v0.2.0/vibetop_0.2.0_linux_amd64.tar.gz"
      sha256 "27c4ddb88cc7c5730bc794483b4b260e2bdfec525a2db12dcdf7602162967876"
    end
  end

  def install
    bin.install "vibetop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vibetop --version")
  end
end
