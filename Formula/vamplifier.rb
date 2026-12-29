# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.0/vamplifier-macos-arm64.tar.gz"
  version "0.15.0"
  sha256 "36028270f6fed8e3c73d872842539cb0d018978c3cedace045a925c66f000dfa"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.0/vamplifier-linux-aarch64.tar.gz"
      sha256 "31bbe3fdc554a17f388d6dcece25308df4b53871cb356e1bff96ae7dbc2517e9"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v0.15.0/vamplifier-linux-x86_64.tar.gz"
      sha256 "28bb753389906d29443bf34cad690fcf0bed7847b27161447906432c28b01eda"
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
