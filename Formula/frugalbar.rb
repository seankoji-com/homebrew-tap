class Frugalbar < Formula
  desc "Track AI usage & dev limits in the macOS menu bar"
  homepage "https://github.com/seankoji-com/frugalbar"
  url "https://github.com/seankoji-com/frugalbar/releases/download/v0.42.7/frugalbar-v0.42.7-arm64.tar.gz"
  sha256 "6d08ed9844ba08a655357e4133c5d420357873f7ba24492fa250148221c774d0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "frugalbar"
    libexec.install "strata-usage-export.py", "strata-usage.sql"
    (bin/"frugalbar-strata-usage").write <<~SH
      #!/bin/sh
      exec /usr/bin/python3 "#{libexec}/strata-usage-export.py" "$@"
    SH
    chmod 0755, bin/"frugalbar-strata-usage"
  end

  service do
    run [opt_bin/"frugalbar"]
    keep_alive true
    process_type :interactive
  end

  test do
    system bin/"frugalbar", "--help"
    system bin/"frugalbar-strata-usage", "--help"
  end
end
