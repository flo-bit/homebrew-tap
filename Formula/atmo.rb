class Atmo < Formula
  desc "Command-line tools and local MCP server for the Atmosphere"
  homepage "https://github.com/flo-bit/atmo-cli"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-darwin-arm64.tar.gz"
      sha256 "63f1a6038107ace0e54f4e2561df01fa983e0e9dd43e4d57b9e0b385743f38a6"
    else
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-darwin-x64.tar.gz"
      sha256 "f3cdf3231c812e23ebfee3783487d1a7a55e742e7e1067a1060033d1811e5432"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-linux-arm64.tar.gz"
      sha256 "31d1d91904ef9c6f5b262b3765dfa37abda78ac74f0bf67c211645d95f85f914"
    else
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-linux-x64.tar.gz"
      sha256 "fc91bac0d53f623c8ec4fa11e204117c59d866e7f884a92d52c5998c5f09bae4"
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
