class Chiltuipa < Formula
  desc "Terminal interface for the Chilpa music player"
  homepage "https://chiltuipa.com"
  url "https://github.com/chiltuipa/chiltuipa/releases/download/v0.5.2/chiltuipa-0.5.2-macos-arm64.tar.gz"
  sha256 "82d8b87b5ecdc95b5f1300f074e00a0f6b9de49a351c128bc44b1bd8198f11b5"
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
