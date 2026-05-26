class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.3/dotkeeper_1.2.3_darwin_arm64.tar.gz"
      sha256 "8823e5b0f61f7afde029f27f1e547b382a4b1b8f59658a690ecf21040c5dd0b4"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.3/dotkeeper_1.2.3_darwin_amd64.tar.gz"
      sha256 "4e1485e1d3c27b29d0dabfcc826789bf27df65a8ee746b743cb72054a1cc029f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.3/dotkeeper_1.2.3_linux_arm64.tar.gz"
      sha256 "7ab129d0947a31e2c3b690eca3cf1325edec4f5d1b537c1af178a53a3c99b975"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.3/dotkeeper_1.2.3_linux_amd64.tar.gz"
      sha256 "6878bb65e12996818d6f8b223bdcf7edafb26c4b70113fe6ac2636a18d062c97"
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
