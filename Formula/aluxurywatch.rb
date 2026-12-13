class Aluxurywatch < Formula
  desc "CLI, SDK and local MCP server for the AluxuryWatch store API"
  homepage "https://aluxurywatches.com/developers/cli"
  url "https://github.com/aluxurywatch/aluxurywatch/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c7d3c0a41d038b417e3a0aa3aa014ed8a10c356e4bc242b7d644317921390197"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aluxurywatch --version")
  end
end
