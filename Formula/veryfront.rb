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
  version "0.1.1299"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1299/veryfront-macos-arm64"
      sha256 "710332e9103ae2403ea16b0f6f2ceeba996dfb9bf5929e8b858ffb3709de831e"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1299/veryfront-macos-x64"
      sha256 "3eaff23e299b07033e1906939318eac3a24ab2a6869e822aa317429700c88726"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1299/veryfront-linux-arm64"
      sha256 "c44570e4028f7a796fb7ac7f92c61f2f9d69df52a853ba7a0f3bba4a77dc6ce1"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1299/veryfront-linux-x64"
      sha256 "75b78322f2edf9e28087f2248f459573753aa7b8d40b7ee674f443d3184b041e"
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
