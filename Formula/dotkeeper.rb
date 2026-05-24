class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.22"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.22/dotkeeper_1.1.22_darwin_arm64.tar.gz"
      sha256 "b9e2b40153b1ac3775bc0e94d7c46ae60c0c8f09201871e013dd524dba7c6d47"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.22/dotkeeper_1.1.22_darwin_amd64.tar.gz"
      sha256 "69f1043294f822b2653eccd61720551297e50351e17ef3cd00334e0ae8b9d2b2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.22/dotkeeper_1.1.22_linux_arm64.tar.gz"
      sha256 "4f3c2fddbe6f4f7946354b5f4c4603fa39c2b63fab7bae965474de573ceed845"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.22/dotkeeper_1.1.22_linux_amd64.tar.gz"
      sha256 "68d2f3b7d2bcb3b2910ec306ca09defcd6ff21018a021b101788f53590a70809"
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
