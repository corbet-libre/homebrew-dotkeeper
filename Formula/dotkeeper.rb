class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.5.0/dotkeeper_0.5.0_darwin_arm64.tar.gz"
      sha256 "11cfef13149a9220e0fd03cbdd2d30d8527b742952047efc7fc3c64781f0bff5"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.5.0/dotkeeper_0.5.0_darwin_amd64.tar.gz"
      sha256 "5544bcbe74c9eddaa5a946a6b4c6b35ff6556292b965e8fb8b04b9c26f9364f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.5.0/dotkeeper_0.5.0_linux_arm64.tar.gz"
      sha256 "0202f5589e69697cbf61416f6a1ded8b85de9bd9ade51f36c38b1f1bff1a5073"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.5.0/dotkeeper_0.5.0_linux_amd64.tar.gz"
      sha256 "9bb7ef9b9c41f82bdd82fae1e708253e266d1b6a2774254d3960f9c3fd23896e"
    end
  end

  depends_on "git"

  def install
    bin.install "dotkeeper"
    doc.install "README.md"
    doc.install "dotkeeper.toml.example"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotkeeper version")
  end
end
