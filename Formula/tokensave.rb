class Tokensave < Formula
  desc "Code intelligence tool that builds semantic knowledge graphs from source code"
  homepage "https://github.com/tokensave-dev/tokensave"
  url "https://github.com/tokensave-dev/tokensave/archive/refs/tags/v7.19.0.tar.gz"
  sha256 "ac1734b8ea741440ca101f707a31678e04827da6b813722b84897f36b479dc24"
  license "MIT"

  bottle do
    root_url "https://github.com/tokensave-dev/tokensave/releases/download/v7.19.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5034094eb83a75128db12523a2991ac364aed7293ad1031a4858b0ed30b4dd57"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3e9d22498c96af1ef8a4558fc10e802a0879ce517c52dce7f67661d94b046c40"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/tokensave", "--help"
  end
end
