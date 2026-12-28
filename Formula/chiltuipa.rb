class Chiltuipa < Formula
  desc "Terminal interface for the Chilpa music player"
  homepage "https://chiltuipa.com"
  url "https://github.com/chiltuipa/chiltuipa/releases/download/v0.4.4/chiltuipa-0.4.4-macos-arm64.tar.gz"
  sha256 "06dc4808d18b268f4fdafd00208b80a0e3518708df49643b1ecc86a8a9533e8a"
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
