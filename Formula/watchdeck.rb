# Filled by scripts/tap-formula.sh from the verified checksums.txt of v0.6.0. Do not edit by hand.
class Watchdeck < Formula
  desc "Every Claude Code session as a live map; turn a denial into a rule in one click"
  homepage "https://github.com/Panda-Taps-LLC/watchdeck"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.6.0/watchdeck_0.6.0_darwin_arm64.tar.gz"
      sha256 "67c466555dc93889f0419e1d269cf6c1e55f0d44390059fb4c1efe674ea90baf"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.6.0/watchdeck_0.6.0_darwin_amd64.tar.gz"
      sha256 "952c764a4702e9f3ee5ac7149da1ba711bae7c33ebb8c9ce37f69dd2ad3a00f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.6.0/watchdeck_0.6.0_linux_arm64.tar.gz"
      sha256 "2a70bfdccc3bf663565acf454a17705d9d687dd0eda99bab6c961ecb00b05f9e"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.6.0/watchdeck_0.6.0_linux_amd64.tar.gz"
      sha256 "0212ab04b4346042a588aef2d5f8f48c8d841e144c8b26804a635b6bc352bfc8"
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
