class AtlassianMcp < Formula
  desc "Local MCP server for Jira and Confluence Cloud using an API token"
  homepage "https://github.com/meslab/atlassian-mcp"
  url "https://github.com/meslab/atlassian-mcp/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "7f29a0a96675abdac217306e4ce47b851754674f293df59267a81e2fdc640c76"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/atlassian-mcp-0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "15b887cc84c87927dce6d8dba6e9a8e065da41e7d6c81f5f85416aaac464c78c"
    sha256 cellar: :any,                 x86_64_linux: "3bebd059a92dcfd9f57c4ebd4abe8c9dea10a3432103a7e1aa0d0047f02e533e"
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
