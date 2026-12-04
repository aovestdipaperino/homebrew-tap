class Tokensave < Formula
  desc "Code intelligence tool that builds semantic knowledge graphs from source code"
  homepage "https://github.com/aovestdipaperino/tokensave"
  url "https://github.com/aovestdipaperino/tokensave/archive/refs/tags/v7.18.1.tar.gz"
  sha256 "0b325188fbae9168cbae0999a6a83b5caab49e0314535d58a6a6efa7bda5b560"
  license "MIT"

  bottle do
    root_url "https://github.com/aovestdipaperino/tokensave/releases/download/v7.18.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a65023084f5b5ae1760cbdd18cd6dcfce5fa83c2703f14b2f0e0d1dfed34fd4f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "fb7530757ca5626939236cb97e39abc0660cca799aec132b092157802071b4db"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/tokensave", "--help"
  end
end
