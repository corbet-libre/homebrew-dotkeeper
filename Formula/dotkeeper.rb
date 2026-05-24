class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.23"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.23/dotkeeper_1.1.23_darwin_arm64.tar.gz"
      sha256 "f09bdbe7cab812d5cad5185ab94eb3e2350d9bce1c1838af55e4d6674d3bbe67"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.23/dotkeeper_1.1.23_darwin_amd64.tar.gz"
      sha256 "6e6b30f65f5f2727350ac15bf7c054d6c7cbdd3b6a33dc713f60d8fdcbd79be6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.23/dotkeeper_1.1.23_linux_arm64.tar.gz"
      sha256 "597a877163a65c4387ea85baaebbc8c7e098718ded0e002c80e8c10e7d42ba7e"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.23/dotkeeper_1.1.23_linux_amd64.tar.gz"
      sha256 "6f9cc540c0b90c85b6907012b73c0f180c807e0fc9a965245c72d500b266da17"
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
