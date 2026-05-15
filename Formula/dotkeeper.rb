class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "0.7.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.7.0/dotkeeper_0.7.0_darwin_arm64.tar.gz"
      sha256 "c980904f678be9a05aac531417d6ae76969f1b92ed21a86cbb5afc5d72826bf5"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.7.0/dotkeeper_0.7.0_darwin_amd64.tar.gz"
      sha256 "3733f40fe11703bcca075b89e464c2c4b443914f9fe4f7a822601fc3ac9af39d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.7.0/dotkeeper_0.7.0_linux_arm64.tar.gz"
      sha256 "5439f0efe055e8c13961022a8ae940694bc5540be8bdf173cf0c7750954f9635"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.7.0/dotkeeper_0.7.0_linux_amd64.tar.gz"
      sha256 "416f65d87e782e2ebed6f3442349ac7731d7114f493b9882712c44f881708a95"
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
