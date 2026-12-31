# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.17.0/vamplifier-macos-arm64.tar.gz"
  version "0.17.0"
  sha256 "810080cdd19995d6d20ca15cce6fa8fb72c2ec881bc43d2f61aabdf7bbcb359d"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.17.0/vamplifier-linux-aarch64.tar.gz"
      sha256 "b49737c4844026f67e4673973e49f97b3a8ed2b1bf5a2f9274f5f9b9b0f58328"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.17.0/vamplifier-linux-x86_64.tar.gz"
      sha256 "74e9f2b2b482616326c0ee8425241eef8a940cdf58be41fc5e9b0e3ed629fd4a"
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
