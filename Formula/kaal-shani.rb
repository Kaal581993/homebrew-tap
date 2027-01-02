class KaalShani < Formula
  desc "Hybrid Rust/C17 AI agent security suite, MCP runtime firewall, skill scanner, and hardware privacy shield"
  homepage "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent"
  version "2.2.0"
  license "GPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.2.0/kaal-shani-v2.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "9d3a5fdcdc9eeb1e32e34a1e34b90c2315af673e76851d2502e103becf78f7f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.2.0/kaal-shani-v2.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85b307223924e256a924806ae4b92cdc6d5b28f109aad26a946a1b69c168804"
    end
  end

  def install
    bin.install "kaal-shani", "shani-mcp-proxy", "shani-netguard", "shani-hwshield"
  end

  test do
    assert_match "kaal-shani 2.2.0", shell_output("#{bin}/kaal-shani --version")
  end
end
