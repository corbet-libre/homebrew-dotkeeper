class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.17"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.17/dotkeeper_1.1.17_darwin_arm64.tar.gz"
      sha256 "58fd2653b9c55b37a4f6686ce0e9832221286903e43d6fb74463197397ebce75"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.17/dotkeeper_1.1.17_darwin_amd64.tar.gz"
      sha256 "1bf9e82f740d3c35fa09dcbb37a25c3d48a8fa075dda1723ed43802eb44af4d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.17/dotkeeper_1.1.17_linux_arm64.tar.gz"
      sha256 "0f7f77289d9c5371d8b11f64bb9b5ee0f7e6b2e6641d51d97ecd101adf381d37"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.17/dotkeeper_1.1.17_linux_amd64.tar.gz"
      sha256 "36c7fb1179eca081a5244e67e0ea23160d425e2b7f3d8cb6a46bf92ee33fcb66"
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
