class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.8/dotkeeper_1.2.8_darwin_arm64.tar.gz"
      sha256 "d97995960d6e9fe4ad0a97a1f16b59f1c0fc66f90773026e58aeda09e5e64cf1"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.8/dotkeeper_1.2.8_darwin_amd64.tar.gz"
      sha256 "8168b9ec98f07101f7891ece8567f06aef18375c5bff5beca56f40fb4f6abfbc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.8/dotkeeper_1.2.8_linux_arm64.tar.gz"
      sha256 "ed87f0265b101860ed0343df407985c2ac7ddafb29c0bb939721884610f309f1"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.8/dotkeeper_1.2.8_linux_amd64.tar.gz"
      sha256 "d676eeca92652ce15180b00faf8e0f7bb2459478af54413daf16851f8b6bdd11"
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
