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
  version "0.1.1295"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1295/veryfront-macos-arm64"
      sha256 "8fdc96fe45da41f364921c4656f8cd5320ffd2aa0a843184db770fbebfb0d79a"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1295/veryfront-macos-x64"
      sha256 "6ca351da448683fe1a71ce7117ac964e6116ce84107bb3910a46ca700007cbbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1295/veryfront-linux-arm64"
      sha256 "134421519e0d75606988d49d3f7b6fb2f3c60bf1b8fdf1519fdd04d36da9b2f4"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1295/veryfront-linux-x64"
      sha256 "9cb3b9bc792fbf98dc851dfd4f63e56a1dd5dd4a71a2664ad82d9c8a4b77a4e6"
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
