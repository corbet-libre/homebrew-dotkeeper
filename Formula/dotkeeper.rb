class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.0.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.2/dotkeeper_1.0.2_darwin_arm64.tar.gz"
      sha256 "6b0deaff7e2cc226f56f474f94b1dd0f1ce3d2a06c0fb87855fcbf34e261e225"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.2/dotkeeper_1.0.2_darwin_amd64.tar.gz"
      sha256 "6c0c88dd15b40be91f1feb6b99843906e211ca48f3660d915ee376787bfdf900"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.2/dotkeeper_1.0.2_linux_arm64.tar.gz"
      sha256 "e84e7d5af1f7475e2b284ac398a19e30cb4e6f7939da052ad0b9cb5421401b8b"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.2/dotkeeper_1.0.2_linux_amd64.tar.gz"
      sha256 "15df3648115a5ca89d750c819d132f9bcca84fe5b33cba8f94eb978672763764"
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
