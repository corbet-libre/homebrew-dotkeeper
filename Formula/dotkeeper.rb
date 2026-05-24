class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.13"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.13/dotkeeper_1.1.13_darwin_arm64.tar.gz"
      sha256 "69514f61381ae38af54666bd9f669d83ade6c5ed9ac2cf3294f6135216c87c3f"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.13/dotkeeper_1.1.13_darwin_amd64.tar.gz"
      sha256 "d412e1e36cd3ce3c4796e3648269591c667125d3180a7e384e225b94bc248c34"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.13/dotkeeper_1.1.13_linux_arm64.tar.gz"
      sha256 "b551c628bbeef00235433fa7910eeb1b707138525cb38be3509498ddc6c2c22d"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.13/dotkeeper_1.1.13_linux_amd64.tar.gz"
      sha256 "5e937e006be6116b0084837eaab0515198754fdcef77e7585a91797f751bd4b3"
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
