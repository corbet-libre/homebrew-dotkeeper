class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "0.9.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.9.1/dotkeeper_0.9.1_darwin_arm64.tar.gz"
      sha256 "f93bb2a60bbf0fb1234eb46cfbd4f7b49ded852277cb74b895a026a9fb4a1f65"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.9.1/dotkeeper_0.9.1_darwin_amd64.tar.gz"
      sha256 "a2621b8192215171299f3329c3ea55ca4413579b49cec4156f0df0464d2bf8bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.9.1/dotkeeper_0.9.1_linux_arm64.tar.gz"
      sha256 "0b069f5849c5063dac2a7070e06b3c96884be66a5098f048792901f53cda5391"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.9.1/dotkeeper_0.9.1_linux_amd64.tar.gz"
      sha256 "d25e096face9bef9b195c507096e5aed6a32e83775b0512e845b5ae2cbaa895e"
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
