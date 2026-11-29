class Awstate < Formula
  desc "Snapshot AWS RDS, ElastiCache, ASG, ECS, ALB, CloudFront and WAF state"
  homepage "https://github.com/meslab/awstate"
  url "https://github.com/meslab/awstate/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "98e971cd23652138c8f0fcad959c9ad64df1134319007ec705450c89c9c897cf"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/awstate-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "5fcc687b9d8100c207a1fbd1aea05fe0c4353507700b152e04bc609e615d0189"
    sha256 cellar: :any,                 x86_64_linux: "e39a7f29fa856e1245bf384a64e65894a0426cd6054b7d0a1c52cbb8955f7210"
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
