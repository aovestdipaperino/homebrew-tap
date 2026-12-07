class PlankAgent < Formula
  desc "Interactive coding agent with a terminal REPL (Qwen, Gemma, Flint and Inkling on pure-Rust engines)"
  homepage "https://github.com/aovestdipaperino/plank"
  url "https://github.com/aovestdipaperino/plank/archive/refs/tags/v8.0.0.tar.gz"
  sha256 "4fcc2519a05838319744ad96e6ee724cd13223d0cc0dd8b7fdb2bdae885b1b9f"
  license "MIT"

  depends_on :macos
  # arm64 only: the Metal engines need Apple silicon, so a source
  # build on Intel would ship no usable GPU engine. Refuse up front.
  depends_on arch: :arm64
  depends_on "rust" => :build

  bottle do
    root_url "https://github.com/aovestdipaperino/plank/releases/download/v8.0.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9e7dfbd29fab8b7f20931ebd9d2779b893567bc00e9d0d2411372bef9ac0ac50"
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/plank", "--help"
  end
end
