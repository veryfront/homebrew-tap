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
  version "0.1.1293"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1293/veryfront-macos-arm64"
      sha256 "3a3e34c280a5a8435db7fd16237f80e29522bdc2105223f28026869c03ad7411"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1293/veryfront-macos-x64"
      sha256 "765d21b5880dc9209d1e68765fd7c4891317058c63cb15769e225234a7d7ac41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1293/veryfront-linux-arm64"
      sha256 "18c76a022e06593ad1f5afe8e7749f68e76d6ec7498cd5f67616c54a468bc59d"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1293/veryfront-linux-x64"
      sha256 "99df5f4a37e8deb446458ea240b6b22ac88d8daad5963462c471a5d3cce6af2b"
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
