class Awstate < Formula
  desc "Snapshot AWS RDS, ElastiCache, ASG, ECS, ALB, CloudFront and WAF state"
  homepage "https://github.com/meslab/awstate"
  url "https://github.com/meslab/awstate/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "96bc554525da094bcae45f99697f88435030102e045ce55b369a047b5834e63a"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/awstate-0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "70b3eb6d871e0f9e5e5d80e3bba57c4e9e224ecbd6292713f6aa3d3a6313575d"
    sha256 cellar: :any,                 x86_64_linux: "a2beba9a73d9d74d83acecb813b3bc81970ed80a59a9d3c4072fc8dd9e621c55"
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
