class Chiltuipa < Formula
  desc "Terminal interface for the Chilpa music player"
  homepage "https://chiltuipa.com"
  url "https://github.com/chiltuipa/chiltuipa/releases/download/v0.5.0/chiltuipa-0.5.0-macos-arm64.tar.gz"
  sha256 "bc118f8f05b165c6931d8b1205b35751c1a2a013ee43106af6d494ff780ac1d6"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "chiltuipa"
  end

  test do
    assert_match "chiltuipa #{version}", shell_output("#{bin}/chiltuipa --version")
  end
end
