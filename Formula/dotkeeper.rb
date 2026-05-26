class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.6/dotkeeper_1.2.6_darwin_arm64.tar.gz"
      sha256 "b143b0af392a0abcf8eaec224a39a00f6206607bd024b33d5a41fa97987d550a"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.6/dotkeeper_1.2.6_darwin_amd64.tar.gz"
      sha256 "5f4d00174cfeab7350104bc5476a66c9772c32cce5ea15a7f4efe16641396c7b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.6/dotkeeper_1.2.6_linux_arm64.tar.gz"
      sha256 "c97f836e11e00f3be41e37daa03db521fc2a8611583dcabf7d936e8495c1de74"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.6/dotkeeper_1.2.6_linux_amd64.tar.gz"
      sha256 "6401eeecb7cc03670786ff15a5aa4ea6a23e54a8f1f76ce5d851b5d3acffa675"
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
