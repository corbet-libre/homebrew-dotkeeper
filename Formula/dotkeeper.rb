class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.1/dotkeeper_1.1.1_darwin_arm64.tar.gz"
      sha256 "619b026e428549a90af6d51c72d999ad125893532312e8bbbde5704b1ff99107"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.1/dotkeeper_1.1.1_darwin_amd64.tar.gz"
      sha256 "baa8fed1af6f2d564f01371b0e20cbdc4001590d04817b830d9936729d79fee3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.1/dotkeeper_1.1.1_linux_arm64.tar.gz"
      sha256 "c4d12a57afac73cce4225734060f83f5b7f9378b934feac5840ce3cb614ee915"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.1/dotkeeper_1.1.1_linux_amd64.tar.gz"
      sha256 "7bad3901dd1353387723618d82b202bbbab221c4f3c19bc9ae93387d9cbb1d21"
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
