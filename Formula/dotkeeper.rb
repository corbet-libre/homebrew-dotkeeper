class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.0/dotkeeper_1.0.0_darwin_arm64.tar.gz"
      sha256 "7b4ceb4daae143b1ac7b2622d0a32c4e66f696123457c932b479a0a0491dbab3"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.0/dotkeeper_1.0.0_darwin_amd64.tar.gz"
      sha256 "bd62b2d13ed9d39359f69c4df3ebcb927e41cc40c8efa2a49ee0cf6c12a11d9a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.0/dotkeeper_1.0.0_linux_arm64.tar.gz"
      sha256 "203004e592e69a7896b5b5db3734115f6e6e355fd7940dfa9d730de9da757284"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.0/dotkeeper_1.0.0_linux_amd64.tar.gz"
      sha256 "e1dc623dd53fa073c7536e74807e229658901447b6be4a28d193c702cd24eee6"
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
