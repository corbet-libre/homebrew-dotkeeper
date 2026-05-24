class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.6/dotkeeper_1.1.6_darwin_arm64.tar.gz"
      sha256 "e9bf8f299abec9f7a983bab673be849ea6ce29febfe315c0a2f320454fad7c59"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.6/dotkeeper_1.1.6_darwin_amd64.tar.gz"
      sha256 "e641609747866d471c858d557a3513922407f083e52ff176a9c6b5261da458ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.6/dotkeeper_1.1.6_linux_arm64.tar.gz"
      sha256 "259e1dd7ee86d86ed3997000b0963daa1e02f434b7f9d796fbb68b6062565edb"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.6/dotkeeper_1.1.6_linux_amd64.tar.gz"
      sha256 "6524c9da6efda1c6bf8fa85c4a19a63314be3abc5fc1aee8ebb0395f8f8f9ec2"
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
