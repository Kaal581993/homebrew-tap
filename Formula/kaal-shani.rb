class KaalShani < Formula
  desc "Hybrid Rust/C17 AI agent security suite, MCP runtime firewall, skill scanner, and hardware privacy shield"
  homepage "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent"
  version "2.2.1"
  license "GPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.2.1/kaal-shani-v2.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "cf0dfce0be2f31989f121e93acef8e895bda383b5c9c11c908b35632f6dd11e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.2.1/kaal-shani-v2.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b8a90c45a4d8c46a5087a1afac1ebc755865155a0075c4764879d17c35437a5"
    end
  end

  def install
    bin.install "kaal-shani", "shani-mcp-proxy", "shani-netguard", "shani-hwshield"
  end

  test do
    assert_match "kaal-shani 2.2.1", shell_output("#{bin}/kaal-shani --version")
  end
end
