class Safari < Formula
  desc "Read Safari bookmarks, Reading List entries, and history from the command-line"
  homepage "https://github.com/electerious/safari"
  url "https://github.com/electerious/safari/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "d881531dfe6aefa40446587f17cd242310ab00fa6fbf0bf9740090ca91ac2f01"
  license "MIT"

  def install
    libexec.install "bin", "lib"
    bin.install_symlink libexec/"bin/safari"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/safari --help")
  end
end
