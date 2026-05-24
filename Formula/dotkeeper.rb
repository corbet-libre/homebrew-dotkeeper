class Dotkeeper < Formula
  desc "P2P file sync with git history — embedded Syncthing + staggered git auto-backup"
  homepage "https://dotkeeper.corbet.ch"
  license "AGPL-3.0-only"
  version "1.1.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.4/dotkeeper_1.1.4_darwin_arm64.tar.gz"
      sha256 "9bfd46ee93a1e54111d10f50e18fb306954a697354a60690f94b614018470968"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.4/dotkeeper_1.1.4_darwin_amd64.tar.gz"
      sha256 "642cacee0bd31df25c72488685eafba3f33afd6ca21ee9ba5fdff69cff64da1b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.4/dotkeeper_1.1.4_linux_arm64.tar.gz"
      sha256 "84d80f13e01295a76c6520d1efd5832c58235b5e94aadb10cce6f863b64ea82f"
    else
      url "https://github.com/julian-corbet/dotkeeper/releases/download/v1.1.4/dotkeeper_1.1.4_linux_amd64.tar.gz"
      sha256 "0ec7dd4f3089d0a9b84872ae710e99f10528d19f448cb7c9baa05cfcddd2fb15"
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
