class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.2/dotkeeper_1.2.2_darwin_arm64.tar.gz"
      sha256 "b5b5a6504cb9eb5d7bc0b04394a49d9fc661e1d02277d39aac12e68b1a499bdb"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.2/dotkeeper_1.2.2_darwin_amd64.tar.gz"
      sha256 "56e7816f3fee572e0b3bc65c4f660cae13413e72cabc41964ebeebdcb5276eaa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.2/dotkeeper_1.2.2_linux_arm64.tar.gz"
      sha256 "971633659d0e2d8bc76692c8329f9bfe3b788bb153ac849a4f2e63ea8654f590"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.2/dotkeeper_1.2.2_linux_amd64.tar.gz"
      sha256 "e5bebebf0526f54342dc5d4808eaffc4975e6fa4562875aeb3aea9313edeedca"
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
