# Filled by scripts/tap-formula.sh from the verified checksums.txt of v0.5.0. Do not edit by hand.
class Watchdeck < Formula
  desc "Every Claude Code session as a live map; turn a denial into a rule in one click"
  homepage "https://github.com/Panda-Taps-LLC/watchdeck"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.5.0/watchdeck_0.5.0_darwin_arm64.tar.gz"
      sha256 "962608725a7f0d7c15624091edd42ba1eda17ebade884ff211f98de1512042ee"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.5.0/watchdeck_0.5.0_darwin_amd64.tar.gz"
      sha256 "727515e07004ff2bff259d9e2e8a00f0bb5330c1d20736eeb1281649ea1b918c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.5.0/watchdeck_0.5.0_linux_arm64.tar.gz"
      sha256 "69365981f3bc37de9ac6746f4c38b5b9a0e2eb5c6298012281832bea9c32143a"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.5.0/watchdeck_0.5.0_linux_amd64.tar.gz"
      sha256 "1367429579a52643c7066c26322a7fbd1145855f9221f389505d302e77a29e81"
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
