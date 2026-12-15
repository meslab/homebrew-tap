class AtlassianMcp < Formula
  desc "Local MCP server for Jira and Confluence Cloud using an API token"
  homepage "https://github.com/meslab/atlassian-mcp"
  url "https://github.com/meslab/atlassian-mcp/archive/refs/tags/v0.0.4.tar.gz"
  sha256 "7716697d32cd91599150de3170d4316c92e171d23bad91f3f3afb7f7edf97cca"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/atlassian-mcp-0.0.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "84a331aa25c2494726676ef70a3b850ab823d60501cec6410177c4041c7b9b89"
    sha256 cellar: :any,                 x86_64_linux: "a5cb4785729200e7cddac44c2ea2ccedf92a9ba6e661796fe1fa4e788a2b34cb"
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
