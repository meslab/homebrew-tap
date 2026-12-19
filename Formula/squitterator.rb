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

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/squitterator-0.3.5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1412e5a4ef73821709edddd2b1e38af42a70c082ca040b5f8011137657bb5c83"
    sha256 cellar: :any,                 x86_64_linux: "a9c65dc83eb396f8254211dc0e1ab730f62e8a417e9d85459a8cca6af6e97f6e"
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
