class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.5/dotkeeper_1.2.5_darwin_arm64.tar.gz"
      sha256 "e79051707ee311cd0cfc6f881c7dec955653b1043f2a63cfca88de4c06e068a8"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.5/dotkeeper_1.2.5_darwin_amd64.tar.gz"
      sha256 "41e78d0ca825d2dec83de2d3c910e7e690d37db14088bbe9cce7ec00f4d84bdc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.5/dotkeeper_1.2.5_linux_arm64.tar.gz"
      sha256 "b6086cc583779a34be88145e1ee55b34c790bae97c5ed2153c20b7e57936e3f5"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.5/dotkeeper_1.2.5_linux_amd64.tar.gz"
      sha256 "df2452c88de93e7028e70cffc438948043051847927e8cb0de2ab60b0057f09c"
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
