class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.2/dotkeeper_1.1.2_darwin_arm64.tar.gz"
      sha256 "90eb9096a52c48f473afac6c9b226f3da0389fb35f1ed49c16e9de8b134a24c0"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.2/dotkeeper_1.1.2_darwin_amd64.tar.gz"
      sha256 "8e07be3c6d5b878ad63bff09db5c6a64b1607c0597de8b2220abb76a1b2d68e2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.2/dotkeeper_1.1.2_linux_arm64.tar.gz"
      sha256 "038ef9d9acb68a9657a827237ad9c2c1121d105c7887105aef8b1a6d41e5dfe5"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.2/dotkeeper_1.1.2_linux_amd64.tar.gz"
      sha256 "a604b25c6a858c374ea427a883da9c0c2638159ddae8299d90953810a6e9eb0d"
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
