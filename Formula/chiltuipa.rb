class Chiltuipa < Formula
  desc "Terminal interface for the Chilpa music player"
  homepage "https://chiltuipa.com"
  url "https://github.com/chiltuipa/chiltuipa/releases/download/v0.4.3/chiltuipa-0.4.3-macos-arm64.tar.gz"
  sha256 "22a534304d8bbc7d2a61a4a90f61caf259dd32771ecca1912f3028e5d5ffc1bb"
  license "MIT"
  revision 1

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "chiltuipa"
  end

  test do
    assert_match "chiltuipa #{version}", shell_output("#{bin}/chiltuipa --version")
  end
end
