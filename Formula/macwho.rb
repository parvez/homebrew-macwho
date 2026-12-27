# Written by scripts/update.sh. Do not edit by hand.
class Macwho < Formula
  desc "MAC address lookup: find which company made a network device"
  homepage "https://github.com/parvez/macwho"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.7.0/macwho-darwin-arm64"
      sha256 "02191624f02e5511b71781e4e9e7e9d53d0c7b1ede7cfa06d11afe5bad5fe3a9"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.7.0/macwho-darwin-amd64"
      sha256 "2d948f42c30ec782bfc244d67d7a5c83bf162da4055f24eb04e9701e847d5247"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.7.0/macwho-linux-arm64"
      sha256 "306df74f5be5eae0fb72661f623d075c805beb24ff01935c4ad4cd80f1036ad8"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.7.0/macwho-linux-amd64"
      sha256 "027f9d01c6b322b615c838cd90d3302fdc575eccc64e63bbff8a06c4888b537a"
    end
  end

  def install
    bin.install Dir["macwho-*"].first => "macwho"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/macwho version").strip
  end
end
