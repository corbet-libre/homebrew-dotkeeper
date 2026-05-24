class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.8/dotkeeper_1.1.8_darwin_arm64.tar.gz"
      sha256 "3eef32835ae69cbd58f9c03eda3dcf3105d86c1f17ef14fa3f82007a0d116d38"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.8/dotkeeper_1.1.8_darwin_amd64.tar.gz"
      sha256 "064cc302051ea4dfde36495c22621cf4522456bfc0efd40816033adcadf6a2ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.8/dotkeeper_1.1.8_linux_arm64.tar.gz"
      sha256 "3a4ab6c8fb9660a23f03194629bc2fd3f41b12d6c591e23b47eab3c43706f898"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.8/dotkeeper_1.1.8_linux_amd64.tar.gz"
      sha256 "b7afc258d69dd7415a3fce23108f066321da215392102571b1eba0dbe8b111f7"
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
