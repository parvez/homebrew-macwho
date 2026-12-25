#!/bin/sh
# Writes Formula/macwho.rb for a macwho release, with the checksums from it.
# Usage: scripts/update.sh v0.3.1
set -eu
tag=${1:?usage: scripts/update.sh <tag, such as v0.3.1>}
case $tag in v[0-9]*) ;; *) echo "not a release tag: $tag" >&2; exit 2 ;; esac
base="https://github.com/parvez/macwho/releases/download/$tag"
sums=$(curl -fsSL "$base/SHA256SUMS")
sum() {
    found=$(printf '%s\n' "$sums" | awk -v f="macwho-$1" '$2 == f { print $1 }')
    [ -n "$found" ] || { echo "no checksum for macwho-$1 in $tag" >&2; exit 1; }
    echo "$found"
}
darwin_arm64=$(sum darwin-arm64)
darwin_amd64=$(sum darwin-amd64)
linux_arm64=$(sum linux-arm64)
linux_amd64=$(sum linux-amd64)
cat >"$(dirname "$0")/../Formula/macwho.rb" <<RUBY
# Written by scripts/update.sh. Do not edit by hand.
class Macwho < Formula
  desc "MAC address lookup: find which company made a network device"
  homepage "https://github.com/parvez/macwho"
  version "${tag#v}"
  license "MIT"

  on_macos do
    on_arm do
      url "$base/macwho-darwin-arm64"
      sha256 "$darwin_arm64"
    end
    on_intel do
      url "$base/macwho-darwin-amd64"
      sha256 "$darwin_amd64"
    end
  end

  on_linux do
    on_arm do
      url "$base/macwho-linux-arm64"
      sha256 "$linux_arm64"
    end
    on_intel do
      url "$base/macwho-linux-amd64"
      sha256 "$linux_amd64"
    end
  end

  def install
    bin.install Dir["macwho-*"].first => "macwho"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/macwho version").strip
  end
end
RUBY
