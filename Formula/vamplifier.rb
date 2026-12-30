# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.2/vamplifier-macos-arm64.tar.gz"
  version "0.15.2"
  sha256 "3236802ed05ac69852e7045bf480844ea3610829234cdf4bb15d84eb98a71802"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.2/vamplifier-linux-aarch64.tar.gz"
      sha256 "b7619ad792df0d3810ea59ba57dc9b9e184b5db4218658139e9e40e2b9693453"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.2/vamplifier-linux-x86_64.tar.gz"
      sha256 "690bb04c14f8c573f2a1a951a5967b6e7245d6018d5f0c520d343eef7f930945"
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
