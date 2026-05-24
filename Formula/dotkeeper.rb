class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.14"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.14/dotkeeper_1.1.14_darwin_arm64.tar.gz"
      sha256 "c07ebdb6d99859c7726296d57d41c42a078193850e5c56072d2f3c6040b2ea5e"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.14/dotkeeper_1.1.14_darwin_amd64.tar.gz"
      sha256 "1795d2247a0d15d707490c6eb8503151a3a78eda55e1e165a5b1def23ac306fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.14/dotkeeper_1.1.14_linux_arm64.tar.gz"
      sha256 "df6513637183f7bdfcf2cc2901fb8d1a11bcfa901a2b86b7c3438dbef686a25d"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.14/dotkeeper_1.1.14_linux_amd64.tar.gz"
      sha256 "6bead891d6f7205875135c74da80d5e6ba3843e07f92fdc0e1aa56d3a5429c01"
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
