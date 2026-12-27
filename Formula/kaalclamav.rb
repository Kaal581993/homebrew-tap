class Kaalclamav < Formula
  desc "Lightweight C17 antivirus, ransomware canary guard, kernel monitor, SSD TBW meter, and agentic shield"
  homepage "https://kaal581993.github.io/KAALCLAMAV/"
  url "https://github.com/Kaal581993/KAALCLAMAV/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "4b2ca009e523e3f2eb62572342c425fe3d0ccbb74055ef31854a529da7af4802"
  license "GPL-2.0-or-later"

  depends_on "cmake" => :build
  depends_on "pkg-config" => :build
  depends_on "clamav"
  depends_on "curl"
  depends_on "openssl@3"
  depends_on "yara"

  def install
    system "cmake", "-S", ".", "-B", "build",
           "-DENABLE_CLAMAV=ON",
           "-DKAAL_ENABLE_UI=OFF",
           *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "KAALCLAMAV", shell_output("#{bin}/kaalclamav --version")
    system "#{bin}/kaalclamav", "--self-test"
  end
end
