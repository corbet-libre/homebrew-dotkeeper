class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.3/dotkeeper_1.1.3_darwin_arm64.tar.gz"
      sha256 "ec503e504c427b09e5d2ef304d3d11fe519849993b04c49c7bf4a77adf745373"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.3/dotkeeper_1.1.3_darwin_amd64.tar.gz"
      sha256 "17cba3e3d850b9da46d9d213ec995326e99d4bd7e0f34ee7f3cde3c10b0e1ce6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.3/dotkeeper_1.1.3_linux_arm64.tar.gz"
      sha256 "fba346f1c2f3beaa4a63cafad0bf582469fccbce48e0b3b8560c05d44231e540"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.3/dotkeeper_1.1.3_linux_amd64.tar.gz"
      sha256 "2c322e2e15db30907ff20dd798d2d225c924187c6dae52af02fb2fb43ae62679"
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
