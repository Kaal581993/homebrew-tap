class KaalShani < Formula
  desc "Hybrid Rust/C17 AI agent security suite, MCP runtime firewall, skill scanner, and hardware privacy shield"
  homepage "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent"
  version "2.2.2"
  license "GPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.2.2/kaal-shani-v2.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "b76fb64169972383b2ccfff0d486ff3feb5458abaed9835b6dea7bc7fff00cf3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/releases/download/v2.2.2/kaal-shani-v2.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca3d9734caa304728e81ee858e678721e8ac48b129cd08e68fe8a110d8540c27"
    end
  end

  def install
    bin.install "kaal-shani", "shani-mcp-proxy", "shani-netguard", "shani-hwshield"
  end

  test do
    assert_match "kaal-shani 2.2.2", shell_output("#{bin}/kaal-shani --version")
  end
end
