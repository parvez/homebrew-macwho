# Written by scripts/update.sh. Do not edit by hand.
class Macwho < Formula
  desc "MAC address lookup: find which company made a network device"
  homepage "https://github.com/parvez/macwho"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.3.1/macwho-darwin-arm64"
      sha256 "15469dfd65dcea65c3a46cde99e78ac7f27e3d4b3137d3c64536083e911134be"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.3.1/macwho-darwin-amd64"
      sha256 "4684b8334410a6b369b9a223af6bfde3b132734329bf24bc3fbe3b4a8264ddbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.3.1/macwho-linux-arm64"
      sha256 "49de806bd13b95bdb6370a117ae2edd3d97037eb2c7fb34a9e1157b17bff1eb4"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.3.1/macwho-linux-amd64"
      sha256 "d52d27b11b92d784c8cebb15f5517a54ce5a8a8babd512110af5539ce6b68206"
    end
  end

  def install
    bin.install Dir["macwho-*"].first => "macwho"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/macwho version").strip
  end
end
