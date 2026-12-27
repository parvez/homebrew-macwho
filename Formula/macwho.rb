# Written by scripts/update.sh. Do not edit by hand.
class Macwho < Formula
  desc "MAC address lookup: find which company made a network device"
  homepage "https://github.com/parvez/macwho"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.6.0/macwho-darwin-arm64"
      sha256 "50be9437171c0bfa900dfe850f8bd9d4dac46e6fa1e8c287e3b32cda843f2dc2"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.6.0/macwho-darwin-amd64"
      sha256 "e5adfba01e66497edc0870597fe8e4193ff7c9b2a25a131d561f4e4c7473cdf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.6.0/macwho-linux-arm64"
      sha256 "7ab6cc658f98cc985ee4c87c84cf57325490e1552032da16648ca0cfc0c17dd5"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.6.0/macwho-linux-amd64"
      sha256 "33ed23c5969bbe009d487a1dee49b561360458cdafb153f5b93111b51a4de957"
    end
  end

  def install
    bin.install Dir["macwho-*"].first => "macwho"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/macwho version").strip
  end
end
