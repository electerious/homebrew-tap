class Jira < Formula
  desc "Search, inspect, and open Jira issues from the command-line"
  homepage "https://github.com/electerious/jira"
  url "https://github.com/electerious/jira/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "4afc15e1d5df2643a48602f7abe5c145c4a9737a23695146760495317dd72206"
  license "MIT"

  depends_on "jq"

  def install
    libexec.install "bin", "lib"
    bin.install_symlink libexec/"bin/jira"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/jira --help")
  end
end
