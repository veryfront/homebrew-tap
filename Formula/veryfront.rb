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
  version "0.1.1294"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1294/veryfront-macos-arm64"
      sha256 "ce9ee16f7cc3ab923f03ec9b4993ef7eb83acf7ce12345118edb2552cc2bb8f4"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1294/veryfront-macos-x64"
      sha256 "76589ddb51b94e2bb661329827867503944c54ef12c7a90c3f5a716b1daa14e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1294/veryfront-linux-arm64"
      sha256 "e6b5350ec591597e875c4f7339e317b2a88c2a72f323fc7b2c0c3a5d270d20e3"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1294/veryfront-linux-x64"
      sha256 "598b9cc6d174390c9a63579a371725f8b6674a6cb97bab7d0a1fd086e3e1994c"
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
