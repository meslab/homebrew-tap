class Awstate < Formula
  desc "Snapshot AWS RDS, ElastiCache, ASG, ECS, ALB, CloudFront and WAF state"
  homepage "https://github.com/meslab/awstate"
  url "https://github.com/meslab/awstate/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "2515c21869f6806242d231c1ae1ea63a7d8db7203f35b6a6f3276b77de3b342a"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/awstate-0.1.5"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "823a71330af0e29960c1ddb2e5d49237852f602fd6456c2153d83cb73aa55178"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "eea7ded1ddc8565712ff3404bffbd6dce3a7b2ff5af82d7cc6751f653401c5a7"
    sha256 cellar: :any,                 x86_64_linux:      "0c19c785b21edff1e11e15a7da9e58791b2b23d24a4465bbc33f60425914c3d7"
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
