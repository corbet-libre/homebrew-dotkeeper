class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.12"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.12/dotkeeper_1.1.12_darwin_arm64.tar.gz"
      sha256 "1f9ab5f33ffbddb511c365dad9efc2285cbf273bb40bf75aa2fa0c8986187671"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.12/dotkeeper_1.1.12_darwin_amd64.tar.gz"
      sha256 "23d11fe4b1775311d12513d12b2acfe877ee81a42775b5e72d424e3bdf93b2e6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.12/dotkeeper_1.1.12_linux_arm64.tar.gz"
      sha256 "9c4334d48eda32f8231ac091da96ae645a1a05136d86a7b6cbdee1aee2e287da"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.12/dotkeeper_1.1.12_linux_amd64.tar.gz"
      sha256 "741c1d24d9695377bbd101fc12a757642a08eb39b206ee3b29727d1a1f5c3aa0"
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
