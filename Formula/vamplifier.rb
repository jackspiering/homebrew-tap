# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.14.0/vamplifier-macos-arm64.tar.gz"
  version "0.14.0"
  sha256 "9eaa784b25398f1f18e97ca7ca07770bb3a52a4e465ea18dbc1efda7b717628d"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.14.0/vamplifier-linux-aarch64.tar.gz"
      sha256 "033ab26180b3f6b036028b5967b07ba7a79b6a109158d4e2afdd0919b3b48f53"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.14.0/vamplifier-linux-x86_64.tar.gz"
      sha256 "2ec6159a20e793f4bff552b938c27bdbda3c886211daec5947bfeae1037f8f99"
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
