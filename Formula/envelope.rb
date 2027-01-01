# Copyright (c) 2026 Tyler Martin
# Licensed under FSL-1.1-ALv2

# Installs the release binaries rather than building from source: only the
# release build has Envelope's Google sign-in client compiled in.
class Envelope < Formula
  desc "All your email accounts in one inbox, shared with your agents"
  homepage "https://u1f4e7.com"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/tymrtn/U1F4E7/releases/download/v1.3.27/envelope-1.3.27-aarch64-apple-darwin.tar.gz"
      sha256 "cffe231ca74e9fe5ce8e76b827368d417f4f6543e97b41d5a38a59d766b5e396"
    end
    on_intel do
      url "https://github.com/tymrtn/U1F4E7/releases/download/v1.3.27/envelope-1.3.27-x86_64-apple-darwin.tar.gz"
      sha256 "3a50de287e70ff3b940707ddc479c2d34071a9708c52a28240510be329e300c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tymrtn/U1F4E7/releases/download/v1.3.27/envelope-1.3.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ce64dfba9e495f0ae5ae176bed590786a90be3fbd5c52b407614db866681d15"
    end
    on_intel do
      url "https://github.com/tymrtn/U1F4E7/releases/download/v1.3.27/envelope-1.3.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6223cd2a4080a5132194604898269481a82b4aecc706ad78d225cf3a7fef85ac"
    end
  end

  def install
    bin.install "envelope"
  end

  test do
    assert_match "envelope #{version}", shell_output("#{bin}/envelope --version")
  end
end
