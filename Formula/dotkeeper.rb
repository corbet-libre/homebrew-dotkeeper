class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.0/dotkeeper_1.1.0_darwin_arm64.tar.gz"
      sha256 "08e590a68ac1735bb2d2da33fbaff025a19821b3509e57718418e4c765088366"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.0/dotkeeper_1.1.0_darwin_amd64.tar.gz"
      sha256 "86f828c881df4b1572742ca8c009eb888c4d2bf97ed495c6887f78d53220a16a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.0/dotkeeper_1.1.0_linux_arm64.tar.gz"
      sha256 "772b63bd6dba41ebfd94488a079d56351159176cd6f5d481261c062bb90bc1f2"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.0/dotkeeper_1.1.0_linux_amd64.tar.gz"
      sha256 "38c41e66c178349aeb4cbbd7f33bcf560350017d071e8250cbffd4cf9c46f4c7"
    end
  end

  depends_on "git"

  def install
    bin.install "dotkeeper"
    doc.install "README.md"
    doc.install "repo-config.toml"
    doc.install "home-manager-denylist.nix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotkeeper version")
  end
end
