class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.9/dotkeeper_1.2.9_darwin_arm64.tar.gz"
      sha256 "ff4d25b591452b7444cddacf72d466ffffe0d5db0d3ee7f2790dda3ec4329cad"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.9/dotkeeper_1.2.9_darwin_amd64.tar.gz"
      sha256 "97098b8648503db07268a41e802cdd6e240c2fc085768aded6bcb452649779f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.9/dotkeeper_1.2.9_linux_arm64.tar.gz"
      sha256 "d06fafdffe5e7aaf1795a6e2ced9e05096eccf8134ccb2bdb8eb83732639c329"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.9/dotkeeper_1.2.9_linux_amd64.tar.gz"
      sha256 "19351c5e74ff028d269843cdcc6364725fcc314b34d60c16ab53acac6f29ba13"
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
