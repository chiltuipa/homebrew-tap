class Chiltuipa < Formula
  desc "Terminal interface for the Chilpa music player"
  homepage "https://chiltuipa.com"
  url "https://github.com/chiltuipa/chiltuipa/releases/download/v0.5.1/chiltuipa-0.5.1-macos-arm64.tar.gz"
  sha256 "45483fb41e3f0f0a766b8cb8b16a84c383ff4a55e6be60017474aca9ac0ce9b2"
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
