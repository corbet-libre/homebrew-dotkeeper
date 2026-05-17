class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "0.9.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.9.0/dotkeeper_0.9.0_darwin_arm64.tar.gz"
      sha256 "8c38252fce1dea5794a72c5ac717e012c7078d7b022a035256343fe544dce203"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.9.0/dotkeeper_0.9.0_darwin_amd64.tar.gz"
      sha256 "b943675467e8155b0dfdcf2dc3e8773750319650036ac89ae8732cd1edbc1032"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.9.0/dotkeeper_0.9.0_linux_arm64.tar.gz"
      sha256 "a2e2b7ad74655c30ff45157f44357efa9ed8d8d8f1a1efb7ed76121e6581a45b"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.9.0/dotkeeper_0.9.0_linux_amd64.tar.gz"
      sha256 "0be34819422a7a192478fafbbc371f6276cbe2b6c1cd63efebad1d496fcbc254"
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
