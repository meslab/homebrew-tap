class Squitterator < Formula
  desc "ADS-B and Mode S decoder with a live terminal aircraft table"
  homepage "https://github.com/meslab/squitterator"
  url "https://github.com/meslab/squitterator/archive/refs/tags/v0.3.6.tar.gz"
  sha256 "6cf636e8a8db13ed2a43c51fdfd06c25edaabef18013e7deee71f16b12c00f7f"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/meslab/homebrew-tap/releases/download/squitterator-0.3.6"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "420d34501a26e0d16be6bd79a8a8018257866df119d9e1a9f7eef95bd6edfd78"
    sha256 cellar: :any,                 x86_64_linux: "1c2fa61bf9a6fc58c86e3459ad4941a341e1d787d7b65b0eb47d0ecd9c2f343e"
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
