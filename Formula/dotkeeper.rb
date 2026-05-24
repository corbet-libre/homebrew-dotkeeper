class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.10"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.10/dotkeeper_1.1.10_darwin_arm64.tar.gz"
      sha256 "55e511417d7bde1bdc736feb9afde264de763e4fc70b2567429d41918a1218aa"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.10/dotkeeper_1.1.10_darwin_amd64.tar.gz"
      sha256 "a9dcee11a6ac10a9a1ebb7b2d0ad04498d6fac3e1dcb0497c3244ed001104004"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.10/dotkeeper_1.1.10_linux_arm64.tar.gz"
      sha256 "aee4cf8c57b1692bb7eea748658e66ac0d44e37f4d5bdf46dc3337637735f501"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.10/dotkeeper_1.1.10_linux_amd64.tar.gz"
      sha256 "9fd70705d764723e1e4f925e7622c58bc579e6f0a23375d657af6388698c7c2c"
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
