class FireblocksCli < Formula
  desc "Command-line interface for Fireblocks infrastructure"
  homepage "https://github.com/fireblocks/fireblocks-cli"
  version "18.0.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/fireblocks/fireblocks-cli/releases/download/v18.0.0/fireblocks-v18.0.0-darwin-arm64.tar.gz"
      sha256 "4ae59bb804fdf0e7712b44492762cdf35c7448f40bc0ae063371e265373947f6"
    end
    on_intel do
      url "https://github.com/fireblocks/fireblocks-cli/releases/download/v18.0.0/fireblocks-v18.0.0-darwin-x64.tar.gz"
      sha256 "2d942a4fb55c7b2a3e38f778603210e043bce86712e5ba90ef222e2e276e07f0"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/fireblocks"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fireblocks --version")
  end
end