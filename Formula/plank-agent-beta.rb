class PlankAgentBeta < Formula
  desc "Interactive coding agent with a terminal REPL (beta channel)"
  homepage "https://github.com/aovestdipaperino/plank"
  url "https://github.com/aovestdipaperino/plank/archive/refs/tags/v8.0.3.tar.gz"
  sha256 "e6e23f049b89ba48e89ffc3d35ee4c934f6ccc7e1b0e636f6cdd4f340fd776fe"
  license "MIT"

  depends_on :macos
  # arm64 only: the Metal engines need Apple silicon, so a source
  # build on Intel would ship no usable GPU engine. Refuse up front.
  depends_on arch: :arm64
  depends_on "rust" => :build

  bottle do
    root_url "https://github.com/aovestdipaperino/plank/releases/download/v8.0.3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f000c1eb30f82e8a2ee33fa5231fb526debdbc471811d39cb1cffc7a4b3b13cb"
  end
  conflicts_with "plank-agent", because: "both install a plank binary"
  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/plank", "--help"
  end
end
