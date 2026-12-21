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
  version "0.1.1292"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1292/veryfront-macos-arm64"
      sha256 "c159e8335d9bec4b6ab9fe9be23332e0a6e91e7f956c17391665081fab11ec49"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1292/veryfront-macos-x64"
      sha256 "c4351c376bd51f6d2fc265dab1f78986422d89dc4b9f59431672db7770306413"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1292/veryfront-linux-arm64"
      sha256 "bfa2a79053da01318d3a3e664bb34ffd56df3a2195c8aa01a95d9cbdaf166e2b"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1292/veryfront-linux-x64"
      sha256 "f62474359a829c81c91e7cfdcb489f1e9ac76137f076013489d7e7b44e64d1f9"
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
