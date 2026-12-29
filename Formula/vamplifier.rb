# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.13.0/vamplifier-macos-arm64.tar.gz"
  version "0.13.0"
  sha256 "b089233b20e2d399eb881540f09002156d5969a38291897ef26b9398ecfb6f94"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.13.0/vamplifier-linux-aarch64.tar.gz"
      sha256 "e307c8b7ebf97279accd294ba17eb018c12828bba0d84997613d690cda8e255f"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.13.0/vamplifier-linux-x86_64.tar.gz"
      sha256 "e04ffaa61c74c24a3b67fb75f855cf99c5eb0297f91604d5d2462571724d5cbf"
    end
  end

  def install
    bin.install "vamplifier"
    bin.install_symlink "vamplifier" => "vamp"
    pkgshare.install "licences"
  end

  test do
    assert_match "Vamplifier #{version} ", shell_output("#{bin}/vamp version")
  end
end
