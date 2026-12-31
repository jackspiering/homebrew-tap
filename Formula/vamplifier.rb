# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.17.1/vamplifier-macos-arm64.tar.gz"
  version "0.17.1"
  sha256 "522638cded6311b6ee66d79adb2f8a352d7ce72b4e22df5db7347322cc90c46f"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.17.1/vamplifier-linux-aarch64.tar.gz"
      sha256 "f20b5100765a13f3767b20d5d903c527e3bbd312a908d3dd16646ced3330daf9"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.17.1/vamplifier-linux-x86_64.tar.gz"
      sha256 "a83b2593f23e9e9d708557067b7f345d8f863d0821bcc00727247866e34abe83"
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
