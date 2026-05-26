class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.7/dotkeeper_1.2.7_darwin_arm64.tar.gz"
      sha256 "113dc15e56d787834e88e6732e06438698a3efee466ecf79742a02cfd16ca57e"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.7/dotkeeper_1.2.7_darwin_amd64.tar.gz"
      sha256 "0fe48bb9591a9e472e3d1f3f23a4fcc2b21c78ec491fdaacc230bfceeb4eafaa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.7/dotkeeper_1.2.7_linux_arm64.tar.gz"
      sha256 "3d8c702c67ad76fbcd8dd9225fbd87710d79530f44f8f2a4f5d4bc3c0e7734cc"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.7/dotkeeper_1.2.7_linux_amd64.tar.gz"
      sha256 "78b8549fcd63d6aa64fdd7a7807473caf330142ac87b06e42d26b85ff28a8057"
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
