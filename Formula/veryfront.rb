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
  version "0.1.1289"

  on_macos do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1289/veryfront-macos-arm64"
      sha256 "0a7a181d70a7b78dd857484b9694108f7f5d6330e6fa9536dfa6b94befbd5489"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1289/veryfront-macos-x64"
      sha256 "9069f2b4890760b201eb94a542157805f14af33fc3aa9c35e2bdbd169bc3ab3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1289/veryfront-linux-arm64"
      sha256 "c07c76f5c27ac0b270898c6127a02776c02d7803efc2657428f15b336caad71f"
    end
    on_intel do
      url "https://github.com/veryfront/veryfront/releases/download/v0.1.1289/veryfront-linux-x64"
      sha256 "794606d90285a4c3283c68659ad35f64c64448a7372512a15bfd88a7cbe0749a"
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
