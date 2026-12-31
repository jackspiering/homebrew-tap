# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.3/vamplifier-macos-arm64.tar.gz"
  version "0.15.3"
  sha256 "caadb2e5dacd34142783de1a056d1081947faa7fac85565e871c1b3e7d33969c"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.3/vamplifier-linux-aarch64.tar.gz"
      sha256 "0f18afa238f172548b30a50004a46dace2e4e907261fda8c10392fd394d24237"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.3/vamplifier-linux-x86_64.tar.gz"
      sha256 "d8cf4afe1a6530bde4a3db102112e7a7ce3637071f63fd78ac878902d12a8abc"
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
