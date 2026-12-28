class Aufgabe < Formula
  desc "Daily task logging made simple"
  homepage "https://github.com/electerious/aufgabe"
  url "https://github.com/electerious/aufgabe/archive/refs/tags/v2.1.1.tar.gz"
  sha256 "d4d36f28d40186d85cc0901181ceebbffae31b046fc8b175cc9715931af83670"
  license "MIT"

  def install
    libexec.install "bin", "lib"
    bin.install_symlink libexec/"bin/aufgabe"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/aufgabe --help")
  end
end
