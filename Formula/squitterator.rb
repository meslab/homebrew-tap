class Squitterator < Formula
  desc "ADS-B and Mode S decoder with a live terminal aircraft table"
  homepage "https://github.com/meslab/squitterator"
  url "https://github.com/meslab/squitterator/archive/refs/tags/v0.3.5.tar.gz"
  sha256 "5bfb7ebc2a095ead34d431f4345d024d000b12ec62f2572cb6f033a2cee12542"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/squitterator --version")
    assert_match "Usage: squitterator", shell_output("#{bin}/squitterator --help")
  end
end
