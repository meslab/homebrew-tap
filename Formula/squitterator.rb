class Squitterator < Formula
  desc "ADS-B and Mode S decoder with a live terminal aircraft table"
  homepage "https://github.com/meslab/squitterator"
  url "https://github.com/meslab/squitterator/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "fa509399e6558febff57914ba35ce24d22d141a3fca5d2133001e3007c07a3ae"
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
