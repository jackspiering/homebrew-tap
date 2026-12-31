# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.16.0/vamplifier-macos-arm64.tar.gz"
  version "0.16.0"
  sha256 "6d8e8594fe46350911d0e2595cfe382778baeeb6ece8a1ff39dfde16f837f325"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.16.0/vamplifier-linux-aarch64.tar.gz"
      sha256 "de39c7d32a3e8f33f58974729dea2bd610a5d632b0a1aabec55254fed64eb1b8"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.16.0/vamplifier-linux-x86_64.tar.gz"
      sha256 "1f659a6b41ef5a70164757dd936e08e0a76211fb0bb71341681192d12deea4cb"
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
