# frozen_string_literal: true

# Charm v2 Go TUI for Rotato deterministic 1Password credential rotation.
class Rotato < Formula
  desc "Zero-lockout 1Password credential rotation TUI"
  homepage "https://seankoji-com.github.io/rotato/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seankoji-com/rotato/releases/download/v0.1.0/rotato-tui_0.1.0_darwin_arm64.tar.gz"
      sha256 "d0109c86cccd8c0f997f86b5ff9d64679b2c521d62009f3020bfc5310847c5a1"
    end
    on_intel do
      url "https://github.com/seankoji-com/rotato/releases/download/v0.1.0/rotato-tui_0.1.0_darwin_amd64.tar.gz"
      sha256 "496b0abb323e20398f98e757b8a7f83cbc331246e8757275ce07864a4a22db6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seankoji-com/rotato/releases/download/v0.1.0/rotato-tui_0.1.0_linux_arm64.tar.gz"
      sha256 "440faece0fa66bcf69778d2da7308ebf03853df7a702c5a32555f0716692128e"
    end
    on_intel do
      url "https://github.com/seankoji-com/rotato/releases/download/v0.1.0/rotato-tui_0.1.0_linux_amd64.tar.gz"
      sha256 "3a5f5c1e59cbb19ab2790107e1777d449e53414f01d7faf3de6846875e435a50"
    end
  end

  def install
    bin.install "rotato-tui"
  end

  def caveats
    <<~EOS
      This formula installs the rotato-tui Go binary.
      Install the Python rotation engine and Chromium separately:
        uv tool install 'rotato[onepassword]'
        uvx playwright install chromium
    EOS
  end

  test do
    assert_match "rotato-tui v#{version}", shell_output("#{bin}/rotato-tui -v")
  end
end
