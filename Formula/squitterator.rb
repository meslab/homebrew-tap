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

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/squitterator-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "b94a821cbfb524f0b3bae2277608744518cd84fc50dbd260c1e8cbc25eeae802"
    sha256 cellar: :any,                 x86_64_linux: "67e53d82fe81b6cb0ac2bae5a363f68e94eaa6bc81979687e6cab8a49d7417f0"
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
