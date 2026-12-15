class AtlassianMcp < Formula
  desc "Local MCP server for Jira and Confluence Cloud using an API token"
  homepage "https://github.com/meslab/atlassian-mcp"
  url "https://github.com/meslab/atlassian-mcp/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a6de5f76814c24f0d252d4c967ae7766413c69c398663b7976b258e9b3cc90d7"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/atlassian-mcp-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "4f4cd9d1b8cce645ba9e44877ab2a449731f0c147ac6ee8d238d1434abfafbd0"
    sha256 cellar: :any,                 x86_64_linux: "638832ee9f9a4dc49e70960528b1326d4197c1626af5dca5dd48ba27532be28d"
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
