class Kaalclamav < Formula
  desc "Lightweight C17 antivirus, kernel monitor, SSD TBW meter, and agentic threat suite"
  homepage "https://kaal581993.github.io/KAALCLAMAV/"
  url "https://github.com/Kaal581993/KAAL_SHANI_Security_Agent/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "e193f8f8599cdf20f0b531e4be92b6e9048f29d1c68645cf7de9428783c63503"
  license "GPL-2.0-or-later"

  depends_on "cmake" => :build
  depends_on "pkg-config" => :build
  depends_on "clamav"
  depends_on "curl"
  depends_on "openssl@3"
  depends_on "yara"

  def install
    system "cmake", "-S", "native", "-B", "build",
           "-DKAAL_ENABLE_UI=OFF",
           *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "KAAL", shell_output("#{bin}/kaal-security-agent --version")
    system "#{bin}/kaal-security-agent", "--self-test"
  end
end
