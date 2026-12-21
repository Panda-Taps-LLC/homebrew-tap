# Filled by scripts/tap-formula.sh from the verified checksums.txt of v0.4.0. Do not edit by hand.
class Watchdeck < Formula
  desc "Every Claude Code session as a live map; turn a denial into a rule in one click"
  homepage "https://github.com/Panda-Taps-LLC/watchdeck"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.4.0/watchdeck_0.4.0_darwin_arm64.tar.gz"
      sha256 "b8f61f7a4ab3e2dd2e73594fd2525535d78688449e9992e8666662298e66ac3a"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.4.0/watchdeck_0.4.0_darwin_amd64.tar.gz"
      sha256 "1cde20c64d98fceec8c9ea03da70be8f7c7a7ab728ddffff5e4fb3729ffe5bd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.4.0/watchdeck_0.4.0_linux_arm64.tar.gz"
      sha256 "180fa22258239652f36fc9fb81a39b48ad85b80ec0dcf17bbf5d228200dae4c8"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.4.0/watchdeck_0.4.0_linux_amd64.tar.gz"
      sha256 "e6d0210d9c4e00bce510d60ccd0df70d4299b463b1f0f385f4acc5fe3e82415f"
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
