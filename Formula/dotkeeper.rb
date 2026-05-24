class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.5/dotkeeper_1.1.5_darwin_arm64.tar.gz"
      sha256 "36b133972032808b53def914894599fd0237f0ac08e01e0f74d79ee12501a2ff"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.5/dotkeeper_1.1.5_darwin_amd64.tar.gz"
      sha256 "da1844941a66f881d1aef0e75d684b9468e40193fccdc212cc31f09b50e5a231"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.5/dotkeeper_1.1.5_linux_arm64.tar.gz"
      sha256 "d4bf288411b6bb911ed64a6aa596b15499223f3ae94d591d27a0ec97efc06082"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.5/dotkeeper_1.1.5_linux_amd64.tar.gz"
      sha256 "391c621482988ed3bbddd26ccac4eeefa495a9ec4aa18b8836f2e5cfb01cc7a9"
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
