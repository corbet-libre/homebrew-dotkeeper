class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "0.8.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.0/dotkeeper_0.8.0_darwin_arm64.tar.gz"
      sha256 "50a11556fe94a5c6cb6a6f6589982fea3a9b1a93ef1bfeca09503ec47e100af3"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.0/dotkeeper_0.8.0_darwin_amd64.tar.gz"
      sha256 "dc4422fbfc462a0a6478f11094eb695b0fcee768e1e07faef1998662fff36788"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.0/dotkeeper_0.8.0_linux_arm64.tar.gz"
      sha256 "4a364f312b775b9efac21785b3f9b4485b14c9a7b49dd5fe491e81ccb1322061"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.0/dotkeeper_0.8.0_linux_amd64.tar.gz"
      sha256 "31f43aefaf859ae11a4a40c2074470199204684eca59beab91f06f1a8eefda80"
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
