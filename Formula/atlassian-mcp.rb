class AtlassianMcp < Formula
  desc "Local MCP server for Jira and Confluence Cloud using an API token"
  homepage "https://github.com/meslab/atlassian-mcp"
  url "https://github.com/meslab/atlassian-mcp/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "8096964238599e7924ffdc8b1deab352d22381a7f5e4ff3aa770b550d66233ba"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/atlassian-mcp-0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ec45318f8176fc9eb26c431ecc0c924b821a6e306747cb5659e17199065acacb"
    sha256 cellar: :any,                 x86_64_linux: "7bf0dc12107f0c9daf3350b015286f6ce1f28d7640ce9d5600d36ab8ee697e81"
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
