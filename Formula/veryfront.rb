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
  version "0.1.1302"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1302/veryfront-macos-arm64"
      sha256 "9f45f88a51a0406fdc5eb49453bb1fc14f266b682b0d8036690c3605c7ac50a4"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1302/veryfront-macos-x64"
      sha256 "9f7abd03eb978a37ab5c0ad11a9a261ea55d6cb8baaa502c13e4ac64ba7a90b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1302/veryfront-linux-arm64"
      sha256 "7f5643d26b92c34fd5f417a2874d07cec5370398858bd4dcb8440d417132fde2"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1302/veryfront-linux-x64"
      sha256 "e09112541103bf4e9eaadf63dbd79b204feac20956bae64e3ec56ccccad9f3fe"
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
