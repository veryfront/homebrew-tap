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
  version "0.1.1297"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1297/veryfront-macos-arm64"
      sha256 "f31db2d105ee3c6b1c07cb5894572b0fceb056bcc544bbdc55a875ef0e1cc043"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1297/veryfront-macos-x64"
      sha256 "423d1c02e316ea1ea0f75e55055b5b7254a723006ee6e0ae3f7d84df1e30ec9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1297/veryfront-linux-arm64"
      sha256 "7a0366e4a09c4ca93424914c5e0431206df1d5d2b40d50ff12e1332c8abd2cf0"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1297/veryfront-linux-x64"
      sha256 "5c9f80d65d5d42b7512e7a3d6f8101e79cb1be11cd62d454f052d1b85e35d251"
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
