class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.0.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.3/dotkeeper_1.0.3_darwin_arm64.tar.gz"
      sha256 "7cc54f8fd449275fe34e6676e34f162d1ddb74b0dcf98176c6e430fcbdea0b8d"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.3/dotkeeper_1.0.3_darwin_amd64.tar.gz"
      sha256 "19f93472624e35e87765518cb108bc206507ebf8333717c72286e76f4ac5ce28"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.3/dotkeeper_1.0.3_linux_arm64.tar.gz"
      sha256 "927529414294cc34f3d0ee238060353b3da83d396a18e5541a604e8bcfd234b3"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.0.3/dotkeeper_1.0.3_linux_amd64.tar.gz"
      sha256 "0f78d6a9e641bea72f124966be62cbf82217c2f3327849aa238cb6e09689920f"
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
