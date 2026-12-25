# Written by scripts/update.sh. Do not edit by hand.
class Macwho < Formula
  desc "MAC address lookup: find which company made a network device"
  homepage "https://github.com/parvez/macwho"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.4.0/macwho-darwin-arm64"
      sha256 "1217056c7a5e73beca096d9a40c027b17cca07085f13a44e22f588af95c7e115"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.4.0/macwho-darwin-amd64"
      sha256 "185cfffd724d5b5e26b7560f826ac359ca67cd8ccb2d8a9d0dea186077d63efe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/parvez/macwho/releases/download/v0.4.0/macwho-linux-arm64"
      sha256 "9805a18843ebf54fb4e2867c520bddb48760704d8c8ce7fc99c11851fc6cb399"
    end
    on_intel do
      url "https://github.com/parvez/macwho/releases/download/v0.4.0/macwho-linux-amd64"
      sha256 "5ab687bdaa6a261ebbcbf54cacb796a81f61c5793111b8558802cc47a582304a"
    end
  end

  def install
    bin.install Dir["macwho-*"].first => "macwho"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/macwho version").strip
  end
end
