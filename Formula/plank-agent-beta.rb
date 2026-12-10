class PlankAgentBeta < Formula
  desc "Interactive coding agent with a terminal REPL (beta channel)"
  homepage "https://github.com/aovestdipaperino/plank"
  url "https://github.com/aovestdipaperino/plank/archive/refs/tags/v8.0.4.tar.gz"
  sha256 "72227484f3fc16cee1d1fc5877e4420cb7bb66c782c916d7170a5bbadd056c5e"
  license "MIT"

  depends_on :macos
  # arm64 only: the Metal engines need Apple silicon, so a source
  # build on Intel would ship no usable GPU engine. Refuse up front.
  depends_on arch: :arm64
  depends_on "rust" => :build

  bottle do
    root_url "https://github.com/aovestdipaperino/plank/releases/download/v8.0.4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2a47d28a47e8d4b8df98d5aac247af91ad32b5a6ca3a17f67116d8670d19a429"
  end
  conflicts_with "plank-agent", because: "both install a plank binary"
  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/plank", "--help"
  end
end
