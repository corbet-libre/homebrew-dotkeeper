class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "0.8.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.2/dotkeeper_0.8.2_darwin_arm64.tar.gz"
      sha256 "633d36fe20c6f2e3d64beeff9327dea7f4940d3b9b7addc9e759b804df4a178f"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.2/dotkeeper_0.8.2_darwin_amd64.tar.gz"
      sha256 "00523f1e00561051cdc74ed73f2aada8ef6e9031323445b0cd0cc62d59dc98ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.2/dotkeeper_0.8.2_linux_arm64.tar.gz"
      sha256 "ac9c09469d748bf60f3ccbac3e0ee13f8e0311508d0a4b0d5260568d22c3a385"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.2/dotkeeper_0.8.2_linux_amd64.tar.gz"
      sha256 "9903b619d39843dd6cfa596a6c64441c175f157bd79c711b31f0314ff7e94d44"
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
