class Atmo < Formula
  desc "Command-line tools and local MCP server for the Atmosphere"
  homepage "https://github.com/flo-bit/atmo-cli"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-darwin-arm64.tar.gz"
      sha256 "232eeb17d5a2d6a97c728d7a2781fbd30ccf698c2400c95bb5cbfb761168ec28"
    else
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-darwin-x64.tar.gz"
      sha256 "21a02ad9f866c65efbaf18550656e983956493157da89f06fa247e89f802a70f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-linux-arm64.tar.gz"
      sha256 "b1c19a80b83413f0d656e5c29dd592c999b36b8067b609c03d51af2a06ae496c"
    else
      url "https://github.com/flo-bit/atmo-cli/releases/download/v#{version}/atmo-linux-x64.tar.gz"
      sha256 "893d48ecdec72050a898e613c50aa4e252850e24f0672fd391a39f630dfbb534"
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
