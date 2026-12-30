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
  version "0.1.1298"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1298/veryfront-macos-arm64"
      sha256 "3dcf0376c345371fbf7eb982d920d11262f4bf0c4e4d115910cfa3d26869fe31"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1298/veryfront-macos-x64"
      sha256 "15b78ade88e91c4586edcc692484a23baca735dda23c4fad51e61522ee7b9dbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1298/veryfront-linux-arm64"
      sha256 "d80f69dadc0ebdd464b327ce48d2154d0f3881f58ad9e5d1ffd70452748f85f4"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1298/veryfront-linux-x64"
      sha256 "7177e8556796a726391e33bd7157ba445091a33476c56920f867d5c7a91c2293"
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
