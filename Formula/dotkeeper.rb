class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.4/dotkeeper_1.2.4_darwin_arm64.tar.gz"
      sha256 "f3af84a2eb1a5373ca1f7f9e35bc989a4d88512be5fb681bd6675f7d13948e2f"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.4/dotkeeper_1.2.4_darwin_amd64.tar.gz"
      sha256 "417e761e8b66097bf0ed91a08d4b5d76888356173dcf76d86483f20e4488e1e2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.4/dotkeeper_1.2.4_linux_arm64.tar.gz"
      sha256 "2934b168eea2acf14e64715eec9482214c02b3d77aca20700c9f96e5644b33aa"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.4/dotkeeper_1.2.4_linux_amd64.tar.gz"
      sha256 "177a8a0b260b846a8997545d58e6d9ba230544a0fedf80c082361a64febb9bf7"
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
