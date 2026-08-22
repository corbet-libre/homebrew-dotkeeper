class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/dotkeeper/releases/download/v1.2.11/dotkeeper_1.2.11_darwin_arm64.tar.gz"
      sha256 "0a3dcac304ede04a993da80ffce563c85405f140875c5197c98119b0e09c49d7"
    else
      url "https://github.com/corbet-labs/dotkeeper/releases/download/v1.2.11/dotkeeper_1.2.11_darwin_amd64.tar.gz"
      sha256 "36663872665e8688b401e4a2c16ae423c7210c40aa269f2337815282ac6e0c6c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/dotkeeper/releases/download/v1.2.11/dotkeeper_1.2.11_linux_arm64.tar.gz"
      sha256 "f4d2a09d5218dd410dbbfefc3421ef921efb1a4ff9ccfe20750d93a1eb1c6ab5"
    else
      url "https://github.com/corbet-labs/dotkeeper/releases/download/v1.2.11/dotkeeper_1.2.11_linux_amd64.tar.gz"
      sha256 "652d1c777a5e1ae12050ad40782d77201bbb29de63faa0a86ee26a41a01f0cf5"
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
