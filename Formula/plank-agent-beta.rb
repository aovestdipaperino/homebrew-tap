class PlankAgentBeta < Formula
  desc "Interactive coding agent with a terminal REPL (beta channel)"
  homepage "https://github.com/aovestdipaperino/plank"
  url "https://github.com/aovestdipaperino/plank/archive/refs/tags/v8.0.2.tar.gz"
  sha256 "686760a96e980a12207066173e0b35c01881e169dcd5b43b5f822f1bf0498a78"
  license "MIT"

  depends_on :macos
  # arm64 only: the Metal engines need Apple silicon, so a source
  # build on Intel would ship no usable GPU engine. Refuse up front.
  depends_on arch: :arm64
  depends_on "rust" => :build

  bottle do
    root_url "https://github.com/aovestdipaperino/plank/releases/download/v8.0.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e459d3ebf1ebb8272b1840bb025ec4429d22b3ed5c1c79eb81617b0b3aec83f1"
  end
  conflicts_with "plank-agent", because: "both install a plank binary"
  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/plank", "--help"
  end
end
