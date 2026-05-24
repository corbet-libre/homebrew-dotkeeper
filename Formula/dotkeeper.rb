class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.21"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.21/dotkeeper_1.1.21_darwin_arm64.tar.gz"
      sha256 "ee2f30192edb9dea0720b4255fd695cdc217becd718ce0b9bf304d1003bb0232"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.21/dotkeeper_1.1.21_darwin_amd64.tar.gz"
      sha256 "b41c1929278b6d2b77f482f2cbdbf1bad6c21df8098d831a99f2fe58f36d04ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.21/dotkeeper_1.1.21_linux_arm64.tar.gz"
      sha256 "9604b1f3efefe97ba28a3e02973d9ebb372fce676d8ada618446186815103d40"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.21/dotkeeper_1.1.21_linux_amd64.tar.gz"
      sha256 "99f08c01fe5cba04f3e85df8869d4b8ed1a64585d527d0e74ae0ba2e68702815"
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
