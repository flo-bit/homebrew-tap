class Atmo < Formula
  desc "Command-line tools and local MCP server for the Atmosphere"
  homepage "https://github.com/flo-bit/atmo-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-darwin-arm64.tar.gz"
      sha256 "6de8c9b5f8accb2964d4c15fdc9a2acd38ce2830cfdfcbc453c02ca3fdd32260"
    else
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-darwin-x64.tar.gz"
      sha256 "dda6ebcaad55b083b8a2dd2c86b2031071af63a8e111e5d6f279fa16809e0ff2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-linux-arm64.tar.gz"
      sha256 "a1d0304c9c377e18ad6a40ee72333dbae5836b928e64735fb891d534b8784b21"
    else
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-linux-x64.tar.gz"
      sha256 "060af2ac3f7f01b0fc6d11b349076f9bcd4392ad83bbbbcbb8cc77249c64fe6e"
    end
    depends_on "libsecret"
  end

  def install
    bin.install "atmo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atmo --version").strip
  end
end
