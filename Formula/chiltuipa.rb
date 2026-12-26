class Chiltuipa < Formula
  desc "Terminal interface for the Chilpa music player"
  homepage "https://chiltuipa.com"
  url "https://github.com/chiltuipa/chiltuipa/releases/download/v0.4.2/chiltuipa-0.4.2-macos-arm64.tar.gz"
  sha256 "9bd73450f555b1d1b85ca552dc0b1dd11046bef1b16fbdd7563b5a58b1a45ee4"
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
