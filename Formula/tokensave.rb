class Tokensave < Formula
  desc "Code intelligence tool that builds semantic knowledge graphs from source code"
  homepage "https://github.com/tokensave-dev/tokensave"
  url "https://github.com/tokensave-dev/tokensave/archive/refs/tags/v7.19.0.tar.gz"
  sha256 "55800d2be2d8b97668cddd476e6956819587c3f021fd04dafe933ed2405b0168"
  license "MIT"

  bottle do
    root_url "https://github.com/tokensave-dev/tokensave/releases/download/v7.19.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3ebe48ebc68ea7fd7656c3a8f2eb3e68d17036f9742b3649f15ea78d6047b03a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "de7f0a0609bb47c66c6ef95efc334a327d436c517404af34008e10787617469a"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/tokensave", "--help"
  end
end
