class Awstate < Formula
  desc "Snapshot AWS RDS, ElastiCache, ASG, ECS, ALB, CloudFront and WAF state"
  homepage "https://github.com/meslab/awstate"
  url "https://github.com/meslab/awstate/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "52c1752218f48d0fe1b64cebc15a122777fb0e92910c199d3f6dd4cb494662c7"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/awstate-0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "af41077a839faa21bd5385e2bafbfb36f79afe5272df5fa40b427201ebdc5ede"
    sha256 cellar: :any,                 x86_64_linux: "a306fdacc8a635d2197c95c8e39b6d755fca3d0fa546d3b65cd4df3c83b107fc"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/awstate --version")
    assert_match "Usage: awstate", shell_output("#{bin}/awstate bogus 2>&1", 2)
  end
end
