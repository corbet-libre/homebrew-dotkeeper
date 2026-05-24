class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.7/dotkeeper_1.1.7_darwin_arm64.tar.gz"
      sha256 "a7a32c937dbddc44ed4c9d7aab4c386daf28e052c101d6c362ae8163a6e07a34"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.7/dotkeeper_1.1.7_darwin_amd64.tar.gz"
      sha256 "d0aeb8bf5541b16f535898ea81b9cafd09f1b2e560495691e2a1f1beffeb20dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.7/dotkeeper_1.1.7_linux_arm64.tar.gz"
      sha256 "5bfe3112b2a172d4031770a7f3e411b81e1e2f0ba2dbbb8480590d8ae75e8361"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.7/dotkeeper_1.1.7_linux_amd64.tar.gz"
      sha256 "4c83305835c5a3223a2bdb9f711c170efde2eb8abb0052a638cfbd76dc758132"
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
