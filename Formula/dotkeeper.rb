class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.18"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.18/dotkeeper_1.1.18_darwin_arm64.tar.gz"
      sha256 "c8fd008b912ea875acbc8e3e1d9b19ff7735ef55cd1490a0783772497315654f"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.18/dotkeeper_1.1.18_darwin_amd64.tar.gz"
      sha256 "b4838220598d4ae28d978773cce0be56e71a721354b12df1e46a2aa52f83808a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.18/dotkeeper_1.1.18_linux_arm64.tar.gz"
      sha256 "344a3158c8a1d1deb2ff302544b117b708d11ff4cb86f79b7ab8fd837872f284"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.18/dotkeeper_1.1.18_linux_amd64.tar.gz"
      sha256 "87e072483ef68107c248a4b56ae8f8b75804f379251f1a2282f7542d21bf540a"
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
