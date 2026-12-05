# Filled by scripts/tap-formula.sh from the verified checksums.txt of v0.2.0. Do not edit by hand.
class Watchdeck < Formula
  desc "Every Claude Code session as a live map; turn a denial into a rule in one click"
  homepage "https://github.com/Panda-Taps-LLC/watchdeck"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.2.0/watchdeck_0.2.0_darwin_arm64.tar.gz"
      sha256 "a517061331836c86aa032abe157699e9d2c61443c40310a475b01b36539360c4"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.2.0/watchdeck_0.2.0_darwin_amd64.tar.gz"
      sha256 "34621a8755abe7cc174fecc1132f85f7999e1e21aefb88ed1ded2f51151a2e81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.2.0/watchdeck_0.2.0_linux_arm64.tar.gz"
      sha256 "2218bf19e76892c1a31acf9d17d927747a55b612b98c01428268abf6f3024449"
    end
    on_intel do
      url "https://github.com/Panda-Taps-LLC/watchdeck/releases/download/v0.2.0/watchdeck_0.2.0_linux_amd64.tar.gz"
      sha256 "1b73ad33a6d96719f1b1aad9ed14ee2fc29684463d92aa10f2a4e3e78d01cf3a"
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
