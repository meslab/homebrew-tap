class AtlassianMcp < Formula
  desc "Local MCP server for Jira and Confluence Cloud using an API token"
  homepage "https://github.com/meslab/atlassian-mcp"
  url "https://github.com/meslab/atlassian-mcp/archive/refs/tags/v0.0.3.tar.gz"
  sha256 "b329ff9e2651be82c1dea13379fb92e7d53f5f8fa6bdf09fb667fdd51ea9275b"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/atlassian-mcp-0.0.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6ac3cd6513bd4afe62475627ca500a2540b3ee121f13774a9bf7fcffb9131e3d"
    sha256 cellar: :any,                 x86_64_linux: "f762d4bf3f41a5e22a87a5da6554a7d48c7e475594411291fa8435bf20589f57"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlassian-mcp --version")
    assert_match "jira_search", shell_output("#{bin}/atlassian-mcp --list-tools")
    assert_match "USAGE:", shell_output("#{bin}/atlassian-mcp --help")
    assert_match "unknown argument", shell_output("#{bin}/atlassian-mcp bogus 2>&1", 2)
  end
end
