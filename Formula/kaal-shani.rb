class KaalShani < Formula
  desc "Hybrid Rust/C17 AI agent security suite, MCP runtime firewall, skill scanner, and hardware privacy shield"
  homepage "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent"
  version "2.3.0"
  license "GPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.3.0/kaal-shani-v2.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "81a10f6ffd7ca55f78265106931e7abe5699d91b26801433dafddc4d73a708d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.3.0/kaal-shani-v2.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b97481721c9ce1e8d247215a96c8ce2db67d5d125161ab1483c8d9cc27b27bf"
    end
  end

  def install
    bin.install "kaal-shani", "shani-mcp-proxy", "shani-netguard", "shani-hwshield"
  end

  test do
    assert_match "kaal-shani 2.3.0", shell_output("#{bin}/kaal-shani --version")
  end
end
