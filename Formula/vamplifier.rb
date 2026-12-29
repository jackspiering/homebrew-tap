# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.12.0/vamplifier-macos-arm64.tar.gz"
  version "0.12.0"
  sha256 "2fdc9e170b17b4d3dce3d1a92c598bb79ef63c5c8ba21ca6e550ca477bf25fc2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.12.0/vamplifier-linux-aarch64.tar.gz"
      sha256 "75d24e663a54bfba1d1a8c7879990e21a78aa03b274cc356db458a250022c2fa"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.12.0/vamplifier-linux-x86_64.tar.gz"
      sha256 "a1f41f09f19ad5bc45097ff807ca7e6da9182f7784c08c82e1ded3e5d54e5ccc"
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
