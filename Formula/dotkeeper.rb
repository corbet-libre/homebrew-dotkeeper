class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.0/dotkeeper_1.2.0_darwin_arm64.tar.gz"
      sha256 "8b4b1dfa71215b9e259ff3fc06ce36fc1b9b3360d92e17fc7fa57fc6591edd8f"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.0/dotkeeper_1.2.0_darwin_amd64.tar.gz"
      sha256 "d22b12f2918888afaec89d149e3c325422e57fdcfe70b370890cb16e01eab214"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.0/dotkeeper_1.2.0_linux_arm64.tar.gz"
      sha256 "c9c89d7d2c52f988b533e3fbb4e5bd8f6bbe11b09eb07b315a21c0dbb80159ae"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.0/dotkeeper_1.2.0_linux_amd64.tar.gz"
      sha256 "4e2e77abbd56e0827261b3b372d46bab3b5f988e249cadf2d87df06ad412d195"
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
