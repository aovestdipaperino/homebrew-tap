class Tokensave < Formula
  desc "Code intelligence tool that builds semantic knowledge graphs from source code"
  homepage "https://github.com/aovestdipaperino/tokensave"
  url "https://github.com/aovestdipaperino/tokensave/archive/refs/tags/v7.18.0.tar.gz"
  sha256 "92caca814e4b3af77c34686f5cc2d54676db485cbe25c0ca4e3cf162baad043a"
  license "MIT"

  bottle do
    root_url "https://github.com/aovestdipaperino/tokensave/releases/download/v7.18.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "03f57c193a7d8568cdb41bbf1409380bce1e5cdebc16cb0b69a5e2ad49432d3a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "181c460a88e366eafa5a7adfca7e18cb2bcdd797217c3fda18ad557bf8f103cd"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/tokensave", "--help"
  end
end
