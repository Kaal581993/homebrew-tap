class KaalShani < Formula
  desc "Hybrid Rust/C17 AI agent security suite, MCP runtime firewall, skill scanner, and hardware privacy shield"
  homepage "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent"
  version "2.1.1"
  license "GPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.1.1/kaal-shani-v2.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "7b9f9028fa339791890b1109d30799cbc399ad62369d4d04818d11a7067ff852"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.1.1/kaal-shani-v2.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7bda4ff3485cd7feb1ae35e3b5211af5f862370a758e91f42a4d3d57498b3f85"
    end
  end

  def install
    bin.install "kaal-shani", "shani-mcp-proxy", "shani-netguard", "shani-hwshield"
  end

  test do
    assert_match "kaal-shani 2.1.1", shell_output("#{bin}/kaal-shani --version")
  end
end
