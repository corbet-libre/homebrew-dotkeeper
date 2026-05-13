class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "0.6.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.6.1/dotkeeper_0.6.1_darwin_arm64.tar.gz"
      sha256 "c93eb8572022ce892f35b5139dc1021ac5ecf3912f98ab90f01392e9c7bd248f"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.6.1/dotkeeper_0.6.1_darwin_amd64.tar.gz"
      sha256 "f7ce555103c1bfb64ecc057f40b63dc51f70b0edf6ea9ecd6c44590a1372773f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.6.1/dotkeeper_0.6.1_linux_arm64.tar.gz"
      sha256 "b904049e4febff0a50fdad3d3b36f091ceaf07ed84bd492003bfc9fc22d1bb4d"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v0.6.1/dotkeeper_0.6.1_linux_amd64.tar.gz"
      sha256 "8309e7ffba359c589b12470067cb47db322ee0f702101dfda464c60e61bed700"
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
