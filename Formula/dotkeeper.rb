class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.2.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.1/dotkeeper_1.2.1_darwin_arm64.tar.gz"
      sha256 "2088a019f17c30b3cf1a5cc0b1c843dff3f919287b116945dec0d92a03111fae"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.1/dotkeeper_1.2.1_darwin_amd64.tar.gz"
      sha256 "efffa0d874d284ecef5824cf54a4e36b3162de7c7cca23832e111e71a1a22281"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.1/dotkeeper_1.2.1_linux_arm64.tar.gz"
      sha256 "192f17be45533657b4c48785ed4162a3047eee03431ff9839f2bc406b10ccec3"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.2.1/dotkeeper_1.2.1_linux_amd64.tar.gz"
      sha256 "1131a7fbfb37198ac28eb67dee78e1d42a574ed6e2287703da75e49881d9bcfc"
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
