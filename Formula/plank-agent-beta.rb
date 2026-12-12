class PlankAgentBeta < Formula
  desc "Interactive coding agent with a terminal REPL (beta channel)"
  homepage "https://github.com/aovestdipaperino/plank"
  url "https://github.com/aovestdipaperino/plank/archive/refs/tags/v8.0.6.tar.gz"
  sha256 "aa86422ccfcd6d422dcb2e776790f97a08f753d3b6f84a3e323889ad7af7c3a7"
  license "MIT"

  depends_on :macos
  # arm64 only: the Metal engines need Apple silicon, so a source
  # build on Intel would ship no usable GPU engine. Refuse up front.
  depends_on arch: :arm64
  depends_on "rust" => :build

  bottle do
    root_url "https://github.com/aovestdipaperino/plank/releases/download/v8.0.6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2743274091ecbb90ef53c82df465cf5c1f0e685a65ca1f37500b77f41da81ecf"
  end
  conflicts_with "plank-agent", because: "both install a plank binary"
  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/plank", "--help"
  end
end
