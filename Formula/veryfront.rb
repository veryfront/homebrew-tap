# Homebrew formula for Veryfront CLI
#
# To use this formula:
#   1. Create a tap: veryfront/homebrew-tap
#   2. Copy this file to: homebrew-tap/Formula/veryfront.rb
#   3. Users can then: brew install veryfront/tap/veryfront
#
# Or submit to homebrew-core for: brew install veryfront

class Veryfront < Formula
  desc "Zero-config React meta-framework for AI-native applications"
  homepage "https://veryfront.com"
  license "MIT"
  version "0.1.1301"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1301/veryfront-macos-arm64"
      sha256 "fe8bb23cbb888e2d671b75c9086424ef7ba9b8418ace04ddd83ed692ac39d558"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1301/veryfront-macos-x64"
      sha256 "124a5e6a4007f009b85d267e42d214d9c631a977a833ccd026450f22d5c004e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1301/veryfront-linux-arm64"
      sha256 "e85056a92278b8d5f4565ff240f8ab2966f2a0d5112e191f5c2bdcae85b03211"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1301/veryfront-linux-x64"
      sha256 "7ed98ea854aba07f06b392df7b96eba41022a5b88a5b8634e39a0c1c499065f7"
    end
  end

  def install
    binary_name = "veryfront"
    if OS.mac?
      binary_name = Hardware::CPU.arm? ? "veryfront-macos-arm64" : "veryfront-macos-x64"
    elsif OS.linux?
      binary_name = Hardware::CPU.arm? ? "veryfront-linux-arm64" : "veryfront-linux-x64"
    end

    # The downloaded file is already the binary
    bin.install Dir["veryfront*"].first => "veryfront"
  end

  test do
    assert_match "veryfront", shell_output("#{bin}/veryfront --version")
  end
end
