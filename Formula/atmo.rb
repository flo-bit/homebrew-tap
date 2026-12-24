class Atmo < Formula
  desc "Command-line tools and local MCP server for the Atmosphere"
  homepage "https://github.com/flo-bit/atmo-cli"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-darwin-arm64.tar.gz"
      sha256 "c31d6a0b347cf6a8784a58c6b87e168c5ad7e0d4117426a6e5e85e284f16695e"
    else
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-darwin-x64.tar.gz"
      sha256 "3bd36b1f816ccc0f38af563da984741931aa52bf93f9808687748cce954f9544"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-linux-arm64.tar.gz"
      sha256 "368ab2d9cf24a05eaed651555b25c83e93f5c43adf89a73c7005060d8ff297f1"
    else
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-linux-x64.tar.gz"
      sha256 "1cb09bc2d9f8014f4db6df2d0d33897c82c42a435eb318a4f6f7aacb65c5210e"
    end
  end

  def caveats
    return unless OS.linux?

    <<~EOS
      Sign-in needs the distribution's libsecret (Ubuntu/Debian: libsecret-1-0,
      Fedora: libsecret) and an unlocked Secret Service on the session bus.
      A Homebrew-only libsecret may not be visible to the system loader.
    EOS
  end

  def install
    bin.install "atmo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atmo --version").strip
  end
end
