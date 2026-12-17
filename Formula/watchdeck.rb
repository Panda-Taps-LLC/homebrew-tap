# Filled by scripts/tap-formula.sh from the verified checksums.txt of v0.3.0. Do not edit by hand.
class Watchdeck < Formula
  desc "Every Claude Code session as a live map; turn a denial into a rule in one click"
  homepage "https://github.com/Panda-Taps-LLC/watchdeck"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.3.0/watchdeck_0.3.0_darwin_arm64.tar.gz"
      sha256 "b5272739bcbbca78f0a8145e580ede34e368ae4a24fcc627f69ebe383c7c8fdd"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.3.0/watchdeck_0.3.0_darwin_amd64.tar.gz"
      sha256 "d4a770d0d508e2805624479ddcced8dec856e04d1c90e4454425b1f15270e126"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.3.0/watchdeck_0.3.0_linux_arm64.tar.gz"
      sha256 "d6f5f7a8a52ed0d5a1081e4e816589c6000e7b053d4f6ab1765c6e94453b1d6b"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.3.0/watchdeck_0.3.0_linux_amd64.tar.gz"
      sha256 "c2b5f9fc9f55df3595e922be3ab2b89356869fe3de97924af28b26cd2d83167c"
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
