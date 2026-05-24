class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.9/dotkeeper_1.1.9_darwin_arm64.tar.gz"
      sha256 "ccf10e3407bc35adfbb045e7df752af5a38350fc96e602c0732ab48d8b37a73b"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.9/dotkeeper_1.1.9_darwin_amd64.tar.gz"
      sha256 "c3964c4029c919083454a1b4166a50530cc038edad894ace49a6a107b63c56da"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.9/dotkeeper_1.1.9_linux_arm64.tar.gz"
      sha256 "381c766be073315fa6c052550274fbcd181d899682ea5abea6b402df87041cbe"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.9/dotkeeper_1.1.9_linux_amd64.tar.gz"
      sha256 "d009733449bfb9a214be0dc3f3262f759c609f87cc34669103a642822db0b729"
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
