class AtlassianMcp < Formula
  desc "Local MCP server for Jira and Confluence Cloud using an API token"
  homepage "https://github.com/meslab/atlassian-mcp"
  url "https://github.com/meslab/atlassian-mcp/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "50c71854b7ddbe6063a741181281ffe36ffea3aa292f1f4f4fe8a8fda3b607b1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/atlassian-mcp-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "af709e864953dd5974aa8a942039fe2813eb2ef2f7ab738aa33b115e980bef4b"
    sha256 cellar: :any,                 x86_64_linux: "8d4ae433be114890290ecd4179443caa3f8204164b754fdc31ca8355052cb859"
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
