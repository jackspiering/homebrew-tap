# Written by Vamplifier's release workflow. Don't change it by hand.
class Vamplifier < Formula
  desc "Hi-fi internet radio player for the terminal"
  homepage "https://github.com/jackspiering/vamplifier"
  url "https://github.com/jackspiering/vamplifier/releases/download/v1.0.0/vamplifier-macos-arm64.tar.gz"
  version "1.0.0"
  sha256 "8cc421f2bb89a85c7e80d3a9ca9924d3702f424baa042e03301240180e53cbee"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/jackspiering/vamplifier/releases/download/v1.0.0/vamplifier-linux-aarch64.tar.gz"
      sha256 "fd010255cfdf930949f82a8acc447edd656a8a99340d3c2966f9a9243d602e94"
    end
    on_intel do
      url "https://github.com/jackspiering/vamplifier/releases/download/v1.0.0/vamplifier-linux-x86_64.tar.gz"
      sha256 "8570dd6ab27706b0fca4a8d7968536fbabc29950b8161b9189d50c9ab77651d8"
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
