class Awstate < Formula
  desc "Snapshot AWS RDS, ElastiCache, ASG, ECS, ALB, CloudFront and WAF state"
  homepage "https://github.com/meslab/awstate"
  url "https://github.com/meslab/awstate/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "f9f2af97020d2c5c81f641006f94d22bf17b85d0bfae5a19bd43a886ae85dabe"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/awstate-0.1.4"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "ed8f43e16368707b18dee6cdc091d30f145d96329d6a90cda31b5c76eecd2e98"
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
