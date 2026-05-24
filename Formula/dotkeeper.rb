class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.19"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.19/dotkeeper_1.1.19_darwin_arm64.tar.gz"
      sha256 "1c2c234c488a026f376cd21e39c479effbe70d0d317b779fdec3ed802073c87d"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.19/dotkeeper_1.1.19_darwin_amd64.tar.gz"
      sha256 "4cbca6a5ad5c7b8011c13a9397cf0cf089c2b7e5c99c8345b9973f690e1c316e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.19/dotkeeper_1.1.19_linux_arm64.tar.gz"
      sha256 "a978793b056f1ef425de11e7fc11ed8d54d046d82ec33904b5f66df128c8e680"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.19/dotkeeper_1.1.19_linux_amd64.tar.gz"
      sha256 "912f13ac0fa47e26796c125f9f93a8a9cdaa8ce8bacd3d28977295cc019c3813"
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
