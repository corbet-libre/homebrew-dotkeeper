class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "0.8.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.1/dotkeeper_0.8.1_darwin_arm64.tar.gz"
      sha256 "882545885173327a1e23032b59e9c09c0e6bbabb6f26e1869e3ecc3abcae6485"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.1/dotkeeper_0.8.1_darwin_amd64.tar.gz"
      sha256 "12cc542c4bd9add3b9c496e5bec038f504e750dfdb1018c5ec07a12edc8d8de0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.1/dotkeeper_0.8.1_linux_arm64.tar.gz"
      sha256 "19a98cbb55eec1676f72978814575c9db0d758503b8bddfc277a82bdacd8ff04"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.8.1/dotkeeper_0.8.1_linux_amd64.tar.gz"
      sha256 "6d5ebeb6d00916756b7e5233495746dd71827807fa6ab6d021430f9f2f0f8be9"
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
