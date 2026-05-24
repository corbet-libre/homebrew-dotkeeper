class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.16"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.16/dotkeeper_1.1.16_darwin_arm64.tar.gz"
      sha256 "e48ef37c2cc7f1eb3ca1c0cbc27c36fd563501cc8bf95eff421e95495de4eb71"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.16/dotkeeper_1.1.16_darwin_amd64.tar.gz"
      sha256 "bb633676b1bae94d8cf7ea08c8bb2afc8dd75f9752a2ae0d6a8b35ab869a6b58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.16/dotkeeper_1.1.16_linux_arm64.tar.gz"
      sha256 "2f18b9e84095df4996315c04254cd6689bdbca739d9c259eb2c82ecc16212d5c"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.16/dotkeeper_1.1.16_linux_amd64.tar.gz"
      sha256 "09a01db1f37471e291a5abfb93762dd99d15c65d12b4af98a7b78b5368e3114a"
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
