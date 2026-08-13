class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.10"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.10/dotkeeper_1.2.10_darwin_arm64.tar.gz"
      sha256 "4470d4d4546e2b13f7303a31f191c4e3f10c3f27d182891fcfbe4ddaa0eae427"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.10/dotkeeper_1.2.10_darwin_amd64.tar.gz"
      sha256 "b9a113b394667acff0b92e18e1adec0f0770c199812256c8f0f9d3b895cc9919"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.10/dotkeeper_1.2.10_linux_arm64.tar.gz"
      sha256 "f3093475456abb9a14c51b3d9ad7600106e9867ae573489ab1e46c1f50bc659d"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.10/dotkeeper_1.2.10_linux_amd64.tar.gz"
      sha256 "28bc715aeeead019df2baae50d20e8d416bee609dab072e8414c09387b096a4c"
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
