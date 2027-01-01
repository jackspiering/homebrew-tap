# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.17.2/vamplifier-macos-arm64.tar.gz"
  version "0.17.2"
  sha256 "c8a29e546120f65a5a19da1aaabba62f33eada61806d14f7fb68b70d5d19a86b"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.17.2/vamplifier-linux-aarch64.tar.gz"
      sha256 "9c386c52576825d8e286774caaa4a4488e20b31fb896690cbb0add830675e619"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.17.2/vamplifier-linux-x86_64.tar.gz"
      sha256 "4766d8d0d899e23e8149f94798276ab6ae34d04a2d0d44c8fd5f9cfec39e57d2"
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
