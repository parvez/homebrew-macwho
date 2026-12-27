# Written by scripts/update.sh. Do not edit by hand.
class Macwho < Formula
  desc "MAC address lookup: find which company made a network device"
  homepage "https://github.com/parvez/macwho"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.5.0/macwho-darwin-arm64"
      sha256 "c20e1eabe7e46ab009033311d396ac60fd8de7c1fb8ec83e724b979f460f2191"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.5.0/macwho-darwin-amd64"
      sha256 "d69f2fd3013777738bcda7fafade953db9e4c2b6eb24088666b2e38aaa8e7998"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.5.0/macwho-linux-arm64"
      sha256 "3f95e8a09aecbf89da37fe94c5002bc2550591074e0ddf1d5fed6a3975668011"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.5.0/macwho-linux-amd64"
      sha256 "04db17afdf12385bb70ba410771318357fdb67d86ab4399ee05f44334db9e2be"
    end
  end

  def install
    bin.install Dir["macwho-*"].first => "macwho"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/macwho version").strip
  end
end
