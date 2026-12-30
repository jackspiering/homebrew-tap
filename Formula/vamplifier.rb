# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.1/vamplifier-macos-arm64.tar.gz"
  version "0.15.1"
  sha256 "4544e97178b2d85380029f920745123952d6e272797170d7e0888d9a5bfde7a0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.1/vamplifier-linux-aarch64.tar.gz"
      sha256 "d02c1de972e9221165967e7c1697d697b58b5a18995e9f321616800e15955327"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.1/vamplifier-linux-x86_64.tar.gz"
      sha256 "0132b415310179456e1dcf9e0711734cf18de9d21c174f5402971dd50192d8c4"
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
