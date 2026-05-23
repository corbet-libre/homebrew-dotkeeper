class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.0.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.1/dotkeeper_1.0.1_darwin_arm64.tar.gz"
      sha256 "5622b86b8b81e43295b833d1b8d81f2a510dfaaf4234f4e99a1271544fa483d6"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.1/dotkeeper_1.0.1_darwin_amd64.tar.gz"
      sha256 "4f99cc00f37f7821aebe4b4a44cbd1874214c71bdf6485917af43ee960f861b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.1/dotkeeper_1.0.1_linux_arm64.tar.gz"
      sha256 "fc6b2bb69437ec3d2991070eca40393343dee1d19d0879371d294b7b3ea32531"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.1/dotkeeper_1.0.1_linux_amd64.tar.gz"
      sha256 "99f082f5f74b5eaff409b80a3b8d793bf15d30da3f37e98e86a95c17cd93c166"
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
