class Asciispace < Formula
  desc "Outer space in your terminal, in the spirit of asciiquarium"
  homepage "https://github.com/genericJE/asciispace"
  url "https://github.com/genericJE/asciispace/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8b92e315c7000a6bd8c815e27e546ee145d2a6256c9ae5b054d2e450cd6bbabf"
  license "MIT"

  uses_from_macos "perl"

  def install
    bin.install "asciispace"
  end

  test do
    assert_match "outer space in your terminal", shell_output("#{bin}/asciispace -h")
  end
end
