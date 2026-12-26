class Chiltuipa < Formula
  desc "Terminal interface for the Chilpa music player"
  homepage "https://chiltuipa.com"
  url "https://github.com/chiltuipa/chiltuipa/releases/download/v0.4.2/chiltuipa-0.4.2-macos-arm64.tar.gz"
  sha256 "6e154dbd2d5bcc5b3cfe8fbb1c980da826559e1ba5faa284450cc908ee811e1a"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "chiltuipa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chiltuipa --version")
  end
end
