class Chiltuipa < Formula
  desc "Terminal interface for the Chilpa music player"
  homepage "https://chiltuipa.com"
  url "https://github.com/chiltuipa/chiltuipa/releases/download/v0.4.3/chiltuipa-0.4.3-macos-arm64.tar.gz"
  sha256 "b802a9a0b5e91e2c799c2043f854ec7571c972081808b37c21c789ad3c7bbd2c"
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
