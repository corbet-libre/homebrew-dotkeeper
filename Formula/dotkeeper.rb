class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.11/dotkeeper_1.1.11_darwin_arm64.tar.gz"
      sha256 "b27e72d5cddbcebffcc1b1ad09802f765db40f83ed102000d09fbaf729fecd1d"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.11/dotkeeper_1.1.11_darwin_amd64.tar.gz"
      sha256 "82f313e0f7044cdd6b21699fc98dfb482d5aca90d488959cbacd1ae4d3cc00df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.11/dotkeeper_1.1.11_linux_arm64.tar.gz"
      sha256 "5353a7cf66dc5efc9eb7bc61e87c203158ebe0d3db16cb228f7504b9ff76b7a7"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.11/dotkeeper_1.1.11_linux_amd64.tar.gz"
      sha256 "4e1ba8937422b24077f4f9a5279d726f516b2c407ba25dde87e28619d4097e78"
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
