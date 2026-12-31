# Filled by scripts/tap-formula.sh from the verified checksums.txt of v0.6.1. Do not edit by hand.
class Watchdeck < Formula
  desc "Every Claude Code session as a live map; turn a denial into a rule in one click"
  homepage "https://github.com/Panda-Taps-LLC/watchdeck"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.6.1/watchdeck_0.6.1_darwin_arm64.tar.gz"
      sha256 "91edbc3d93eaa227b81f506104a6d178d62bffcbe6831eb5208f8fc06058222f"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.6.1/watchdeck_0.6.1_darwin_amd64.tar.gz"
      sha256 "8f8a0a7ba82fd83beb861c98dda7fadd9ab6aea1fac52bc77c48ea619db6b1f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.6.1/watchdeck_0.6.1_linux_arm64.tar.gz"
      sha256 "5d7901ad3ae025258cd69b39db8b06f60b92601d62bb786ba61f8cdbb95ec46c"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.6.1/watchdeck_0.6.1_linux_amd64.tar.gz"
      sha256 "0390421b8aefea0b54601fee5359794efa6a9f27a3d487a4a6f38b8f897eb904"
    end
  end

  def install
    bin.install "watchdeck"
  end

  def caveats
    <<~EOS
      Next: watchdeck setup
    EOS
  end

  test do
    assert_match "watchdeck", shell_output("#{bin}/watchdeck version")
  end
end
