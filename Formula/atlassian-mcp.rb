class AtlassianMcp < Formula
  desc "Local MCP server for Jira and Confluence Cloud using an API token"
  homepage "https://github.com/meslab/atlassian-mcp"
  url "https://github.com/meslab/atlassian-mcp/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "1e2af2811e7fd25cb1cf3942afe01821b4ba684b05c9083d772098bd2168c6a3"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/atlassian-mcp-0.0.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "de4590e5e78f710e1622fc6217dac866f5c58bb829f96cc3e46628c73f45b553"
    sha256 cellar: :any,                 x86_64_linux: "5769778a26553d52a0beb779fbb37fd7a9657c7115b15f913f818e86a7ddae86"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlassian-mcp --version")
    assert_match "jira_search", shell_output("#{bin}/atlassian-mcp --list-tools")
  end
end
