class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.15"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.15/dotkeeper_1.1.15_darwin_arm64.tar.gz"
      sha256 "7464707a33070769d8da0a8894f01624947ce09991774ce5574b6e74999f0e5b"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.15/dotkeeper_1.1.15_darwin_amd64.tar.gz"
      sha256 "747491f450842b1157afd07882330884626f634d3dd58cfc1918574cd4645507"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.15/dotkeeper_1.1.15_linux_arm64.tar.gz"
      sha256 "912c26fd345803ad1aac9abe89aa31e1011f594558b7cd64daf29098500712ff"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.15/dotkeeper_1.1.15_linux_amd64.tar.gz"
      sha256 "5e103cb73f011bcc5a38f42c4ad43c7a2015f68372a31029731fe4454edf629f"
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
