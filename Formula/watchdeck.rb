# Filled by scripts/tap-formula.sh from the verified checksums.txt of v0.5.1. Do not edit by hand.
class Watchdeck < Formula
  desc "Every Claude Code session as a live map; turn a denial into a rule in one click"
  homepage "https://github.com/Panda-Taps-LLC/watchdeck"
  version "0.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.5.1/watchdeck_0.5.1_darwin_arm64.tar.gz"
      sha256 "d7ced995a713acc19d9b1d74497effeebddb047ecc76a29ce890818f8c966f2e"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.5.1/watchdeck_0.5.1_darwin_amd64.tar.gz"
      sha256 "8ba5e9fc2c33829992b7f6dde341eef06074d517d7980a9d7c39f35965a43675"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.5.1/watchdeck_0.5.1_linux_arm64.tar.gz"
      sha256 "19523fe56617dccfdd60deb8fbef11f4bc5828c372cbc9c2430a685be52deace"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.5.1/watchdeck_0.5.1_linux_amd64.tar.gz"
      sha256 "b4b1d4249364a8ab177539926758902a29b2a545d7eca23523dbaf5dc4a1896f"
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
