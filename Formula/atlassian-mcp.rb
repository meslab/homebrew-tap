class AtlassianMcp < Formula
  desc "Local MCP server for Jira and Confluence Cloud using an API token"
  homepage "https://github.com/meslab/atlassian-mcp"
  url "https://github.com/meslab/atlassian-mcp/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "9cf1294f472aec96246684e608d8249820befe46a0e31ab5800dbdceba38627a"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/atlassian-mcp-0.1.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "5d600607d3940b990402099c83ee3e9ed4ac85e2c877400ed5505823ad3b9331"
    sha256 cellar: :any,                 x86_64_linux: "7c8dab444ff4521314e97698cc7f77caa677dc68f181a6d136439b9ffdc20bed"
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
